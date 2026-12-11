exports.handler = async function(event, context) {
  if (event.httpMethod === 'POST') {
    const data = JSON.parse(event.body);
    console.log('Webhook received:', data);
    return {
      statusCode: 200,
      body: JSON.stringify({ message: 'Webhook received' }),
    };
  } else {
    return {
      statusCode: 405,
      body: 'Method Not Allowed',
    };
  }
}
