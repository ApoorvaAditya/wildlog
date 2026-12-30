// The globe on Android and web. `web_park_globe.dart` sends the parks and
// their looks and gets taps back. Everything it needs is in this folder: it
// never uses the network. Adapted from Visado's globe.
'use strict';

const EDGE = 85.0511287798; // Where the square world of web maps ends.

const send = (message) => {
  const text = JSON.stringify(message);
  if (window.Host) window.Host.postMessage(text);
  else window.parent.postMessage(text, window.location.origin);
};
// Without WebGL the map below cannot start. The app says so instead.
window.addEventListener('error', () => send({ type: 'failed' }));

const map = new maplibregl.Map({
  container: 'globe',
  attributionControl: false,
  center: [-100, 38],
  zoom: 1.6,
  minZoom: 0.4,
  maxZoom: 6,
  maxPitch: 0,
  dragRotate: false,
  pitchWithRotate: false,
  style: {
    version: 8,
    projection: { type: 'globe' },
    sky: { 'atmosphere-blend': 0.12 },
    sources: {
      earth: {
        type: 'image',
        url: window.earthAtNight,
        coordinates: [[-180, EDGE], [180, EDGE], [180, -EDGE], [-180, -EDGE]],
      },
      parks: { type: 'geojson', data: { type: 'FeatureCollection', features: [] } },
    },
    layers: [
      { id: 'sea', type: 'background', paint: { 'background-color': '#0a0f1a' } },
      { id: 'earth', type: 'raster', source: 'earth', paint: { 'raster-brightness-min': 0.03, 'raster-saturation': -0.1, 'raster-fade-duration': 0 } },
      {
        id: 'parks',
        type: 'circle',
        source: 'parks',
        // Visited parks lie above the others.
        layout: { 'circle-sort-key': ['get', 'order'] },
        paint: {
          'circle-radius': ['get', 'radius'],
          'circle-color': ['get', 'fill'],
          'circle-stroke-color': ['get', 'line'],
          'circle-stroke-width': ['get', 'width'],
          'circle-pitch-alignment': 'map',
        },
      },
    ],
  },
});
map.touchZoomRotate.disableRotation();
map.keyboard.disableRotation();

// The globe grows towards the poles, as web maps do: how many degrees fit
// depends on the latitude in the middle.
const stretch = (lat) => Math.cos((lat * Math.PI) / 180);

const commands = {
  // GeoJSON points, each with its look in its properties.
  parks({ parks }) {
    map.getSource('parks').setData(parks);
    map.once('idle', () => send({ type: 'shown' }));
  },
  // `span` is how many degrees should fit.
  turn({ lat, lng, span, animate }) {
    const room = Math.min(window.innerWidth, window.innerHeight);
    const scale = (room * 0.7 * 360) / (512 * span);
    const zoom = Math.log2(scale * stretch(lat));
    const camera = { center: [lng, lat], zoom: Math.min(Math.max(zoom, 0.4), 4.5) };
    if (animate) map.flyTo({ ...camera, duration: 1400, essential: true });
    else map.jumpTo(camera);
  },
};

const receive = (text) => {
  const { type, ...command } = JSON.parse(text);
  commands[type](command);
};
window.receive = receive;
window.addEventListener('message', (event) => {
  if (event.source === window.parent && event.origin === window.location.origin && typeof event.data === 'string') receive(event.data);
});

map.on('click', ({ point, lngLat }) => {
  // Next to the globe the library answers with the nearest point on it.
  if (map.project(lngLat).dist(point) > 2) return;
  send({
    type: 'tap',
    lat: lngLat.lat,
    lng: lngLat.wrap().lng,
    // Degrees under a finger.
    reach: (20 * 360 * stretch(map.getCenter().lat)) / (512 * 2 ** map.getZoom()),
  });
});
// Names, for a mouse.
const name = new maplibregl.Popup({ closeButton: false, closeOnClick: false, className: 'name', offset: 12 });
map.on('mousemove', ({ point, lngLat, originalEvent }) => {
  const [park] = originalEvent.buttons ? [] : map.queryRenderedFeatures(point, { layers: ['parks'] });
  map.getCanvas().style.cursor = park ? 'pointer' : '';
  if (park) name.setLngLat(lngLat).setText(park.properties.name).addTo(map);
  else name.remove();
});
map.on('mouseout', () => name.remove());

map.once('load', () => send({ type: 'ready' }));
