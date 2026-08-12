import { useState, useEffect } from 'react'
import { supabase } from './lib/supabaseClient'

function App() {
  const [locations, setLocations] = useState<any[]>([])
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    async function fetchLocations() {
      const { data, error } = await supabase.from('locations').select('*')
      if (error) {
        console.error('Error fetching locations:', error)
      } else {
        setLocations(data)
      }
      setLoading(false)
    }

    fetchLocations()
  }, [])

  if (loading) {
    return <p>Loading...</p>
  }

  return (
    <div>
      <h1>Locations</h1>
      <p>Found {locations.length} locations.</p>
    </div>
  )
}

export default App