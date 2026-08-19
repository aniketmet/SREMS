const { Server } = require('socket.io');

function initSocket(httpServer, clientUrl) {
  const io = new Server(httpServer, {
    cors: { origin: clientUrl, methods: ['GET', 'POST'] },
  });

  io.on('connection', (socket) => {
    socket.on('join:admin', () => socket.join('admin'));
    socket.on('join:builder', (builderId) => socket.join(`builder:${builderId}`));

    socket.on('visitor:update', (data) => {
      io.to('admin').emit('analytics:live', data);
    });

    socket.on('disconnect', () => {});
  });

  return io;
}

module.exports = { initSocket };
