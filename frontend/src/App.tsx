import {useState, useEffect} from 'react';
import './App.css';
import axios from 'axios';

function App() {
    const [demoText, setDemoText] = useState(null);

    useEffect(() => {
        axios.get('/api/hello-world')
            .then(({data}) => setDemoText(data));
    }, []);

    return (
        <div className="App">
            <h1>Demo application</h1>
            <p>
                Demo text: {demoText}
            </p>
        </div>
    )
}

export default App
