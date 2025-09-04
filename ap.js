const { useState, useEffect } = React;

const LoginPage = ({ onLogin }) => {
  const [username, setUsername] = useState("");
  const [password, setPassword] = useState("");

  const handleLogin = () => {
    if (username === "hackthon" && password === "hacker") {
      onLogin();
    } else {
      alert("Incorrect username or password.");
    }
  };

  return (
    <div className="min-h-screen flex items-center justify-center bg-gray-900">
      <div className="bg-white p-8 rounded-2xl shadow-lg w-full max-w-md text-center">
        <div className="text-5xl mb-4">🚦</div>
        <h2 className="text-gray-900 text-2xl font-bold mb-6">Login</h2>
        <input
          className="w-full mb-4 px-4 py-2 rounded bg-gray-100 text-black"
          type="text"
          placeholder="Username"
          value={username}
          onChange={(e) => setUsername(e.target.value)}
        />
        <input
          className="w-full mb-6 px-4 py-2 rounded bg-gray-100 text-black"
          type="password"
          placeholder="Password"
          value={password}
          onChange={(e) => setPassword(e.target.value)}
        />
        <button
          onClick={handleLogin}
          className="w-full py-2 bg-green-600 text-white rounded-full hover:bg-green-700 transition"
        >
          LOG IN
        </button>
      </div>
    </div>
  );
};

const LocationPage = ({ onSelectLocation }) => {
  const locations = ["Delhi - Signal 1", "Mumbai - Junction 3", "Bangalore - Crossroad"];

  return (
    <div className="min-h-screen bg-gradient-to-b from-blue-100 to-white p-6">
      <h1 className="text-3xl font-bold text-center text-blue-800 mb-6">Locations</h1>
      <div className="grid md:grid-cols-2 lg:grid-cols-3 gap-6">
        {locations.map((loc, i) => (
          <div
            key={i}
            onClick={() => onSelectLocation(loc)}
            className="cursor-pointer bg-white rounded-xl shadow-lg p-6 hover:bg-blue-50 border border-blue-200 text-center text-blue-900 font-semibold text-lg"
          >
            {loc}
          </div>
        ))}
      </div>
    </div>
  );
};

const TrafficDashboard = ({ location }) => {
  const [lightStatus, setLightStatus] = useState({
    north: "green",
    south: "red",
    east: "red",
    west: "red",
  });
  const [manualMode, setManualMode] = useState(false);

  useEffect(() => {
    const map = L.map("map").setView([28.6139, 77.2090], 13);
    L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png", {
      attribution: "&copy; OpenStreetMap contributors",
    }).addTo(map);
    L.marker([28.6139, 77.2090])
      .addTo(map)
      .bindPopup(`Traffic Center: ${location}`)
      .openPopup();

    return () => map.remove();
  }, [location]);

  const setGreenLight = (direction) => {
    setLightStatus({
      north: direction === "north" ? "green" : "red",
      south: direction === "south" ? "green" : "red",
      east: direction === "east" ? "green" : "red",
      west: direction === "west" ? "green" : "red",
    });
  };

  return (
    <div className="min-h-screen p-6 bg-gray-100">
      <h1 className="text-3xl font-bold mb-4 text-center text-blue-900">
        Traffic Dashboard - {location}
      </h1>
      <div className="grid md:grid-cols-2 gap-6">
        <div className="bg-white p-4 rounded-xl shadow">
          <h2 className="text-lg font-semibold mb-2">Live Map</h2>
          <div id="map" className="rounded-lg"></div>
        </div>

        <div className="bg-white p-4 rounded-xl shadow">
          <h2 className="text-lg font-semibold mb-4">Controls</h2>
          <label className="flex items-center mb-4">
            <input
              type="checkbox"
              checked={manualMode}
              onChange={() => setManualMode(!manualMode)}
              className="mr-2"
            />
            Manual Mode
          </label>
          {manualMode && (
            <div className="space-y-2">
              {["north", "south", "east", "west"].map((dir) => (
                <button
                  key={dir}
                  onClick={() => setGreenLight(dir)}
                  className="block w-full px-4 py-2 bg-blue-600 text-white rounded hover:bg-blue-700 capitalize"
                >
                  Set {dir} Green
                </button>
              ))}
            </div>
          )}
        </div>

        <div className="bg-white p-4 rounded-xl shadow col-span-full">
          <h2 className="text-lg font-semibold mb-4">Traffic Light Status</h2>
          <div className="grid grid-cols-2 gap-4">
            {Object.entries(lightStatus).map(([dir, col]) => (
              <div key={dir} className="flex items-center">
                <div
                  className={`w-5 h-5 rounded-full mr-2 ${col === "green" ? "bg-green-500" : "bg-red-500"}`}
                ></div>
                <span className="capitalize text-gray-800">{dir}</span>
              </div>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
};

const App = () => {
  const [loggedIn, setLoggedIn] = useState(false);
  const [selectedLocation, setSelectedLocation] = useState(null);

  if (!loggedIn) return <LoginPage onLogin={() => setLoggedIn(true)} />;
  if (!selectedLocation) return <LocationPage onSelectLocation={setSelectedLocation} />;
  return <TrafficDashboard location={selectedLocation} />;
};

ReactDOM.render(<App />, document.getElementById("root"));