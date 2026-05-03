# TFTP - Trivial File Transfer Protocol

## Project Brief
Implemented a complete TFTP (Trivial File Transfer Protocol) client-server application in C for file transfer over UDP. Developed client operations (connect, get, put, disconnect) with IP validation, server-side file handling, and support for multiple transfer modes (octet, netascii, normal). Implemented reliable data transfer using acknowledgments, error handling, and timeout mechanisms following RFC 1350 specification.

## Overview
A full-featured TFTP implementation that enables file transfer between client and server using UDP sockets. The project demonstrates network programming concepts including socket programming, UDP communication, packet handling, and reliable data transfer protocols. Supports bidirectional file transfer with multiple transfer modes and robust error handling.

## Features

### Client Operations
1. **connect** - Connect to TFTP server with IP validation
2. **disconnect** - Disconnect from server
3. **get** - Download file from server
4. **put** - Upload file to server
5. **mode** - Change transfer mode (octet/netascii/normal)
6. **exit** - Terminate client application

### Transfer Modes
- **octet** - Binary mode (1 byte at a time)
- **netascii** - Text mode with CRLF conversion
- **normal** - Standard mode (512 bytes per packet)

### TFTP Protocol Implementation
- **RRQ (Read Request)** - Request file download
- **WRQ (Write Request)** - Request file upload
- **DATA** - Data packet transmission
- **ACK** - Acknowledgment packet
- **ERROR** - Error notification

### Key Features
- ✅ UDP-based communication (Port 6969)
- ✅ Packet-based data transfer (512-byte blocks)
- ✅ Acknowledgment-based reliability
- ✅ Timeout and retransmission (5 seconds)
- ✅ IP address validation
- ✅ File permission handling
- ✅ Multiple transfer modes
- ✅ Error handling and recovery
- ✅ Connection state management

## Project Structure
```
TFTP_Project/
├── server/
│   ├── tftp_server.c       # Server main program
│   ├── tftp.c              # Server file transfer logic
│   ├── tftp.h              # Common header file
│   ├── server_file.txt     # Sample server file
│   └── client_file.txt     # Received from client
├── client/
│   ├── tftp_client.c       # Client main program
│   ├── tftp.c              # Client file transfer logic
│   ├── tftp.h              # Common header file
│   ├── tftp_client.h       # Client-specific header
│   ├── client_file.txt     # Sample client file
│   └── server_file.txt     # Downloaded from server
├── Output_Images...pdf     # Screenshots
└── README.md               # Documentation
```

## Technologies Used
- **Advanced C** - Socket programming, Network programming, File handling
- **Linux System Programming** - UDP sockets, Network I/O
- **Network Protocols** - TFTP (RFC 1350), UDP/IP
- **Socket API** - socket(), bind(), sendto(), recvfrom()
- **File Operations** - open(), read(), write(), chmod()
- **Error Handling** - errno, timeout mechanisms
- **Data Structures** - Packet structures, unions
- **GCC Compiler** - Standard C compilation

## How to Build

### Server
```bash
cd Trivial_File_Transfer_Protocol_TFTP/server
gcc tftp_server.c tftp.c -o server
```

### Client
```bash
cd Trivial_File_Transfer_Protocol_TFTP/client
gcc tftp_client.c tftp.c -o client
```

## How to Run

### Start Server
```bash
cd server
./server
```
Server will start listening on port 6969.

### Start Client
```bash
cd client
./client
```

## Usage Examples

### Connect to Server
```
tftp> connect
Enter IP address: 127.0.0.1
✓ Connected to server at 127.0.0.1:6969
```

### Download File (GET)
```
tftp> get
Enter filename to download: server_file.txt
✓ File downloaded successfully
```

### Upload File (PUT)
```
tftp> put
Enter filename to upload: client_file.txt
✓ File uploaded successfully
```

### Change Transfer Mode
```
tftp> mode
Enter mode (octet/netascii/normal): octet
✓ Mode changed to octet
```

### Disconnect
```
tftp> disconnect
✓ Disconnected from server
```

### Exit
```
tftp> exit
✓ Exiting...
```

## TFTP Protocol Details

### Packet Structure
```c
typedef struct {
    uint16_t opcode;  // Operation code
    union {
        struct {
            char filename[256];
            char mode[8];
        } request;  // RRQ/WRQ
        struct {
            uint16_t block_number;
            char data[512];
        } data_packet;  // DATA
        struct {
            uint16_t block_number;
        } ack_packet;  // ACK
        struct {
            uint16_t error_code;
            char error_msg[512];
        } error_packet;  // ERROR
    } body;
} tftp_packet;
```

### OpCodes
| OpCode | Name | Description |
|--------|------|-------------|
| 1 | RRQ | Read Request |
| 2 | WRQ | Write Request |
| 3 | DATA | Data Packet |
| 4 | ACK | Acknowledgment |
| 5 | ERROR | Error Packet |

## Transfer Modes Explained

### Octet Mode
- Binary transfer
- 1 byte per packet
- No data conversion
- Suitable for binary files

### Netascii Mode
- Text transfer with CRLF conversion
- Adds '\r' after '\n'
- 512 bytes per packet
- Suitable for text files

### Normal Mode
- Standard transfer
- 512 bytes per packet
- No data conversion
- Default mode

## IP Address Validation

The client validates IP addresses with the following rules:
- ✅ Only digits and dots allowed
- ✅ Exactly 3 dots required
- ✅ No leading zeros in segments
- ✅ No consecutive dots
- ✅ No dots at start or end
- ✅ Each segment: 0-255 range
- ✅ Format: "0.0.0.0" to "255.255.255.255"

## File Operations

### GET Operation Flow
1. Client sends RRQ with filename and mode
2. Server validates file existence and permissions
3. Server sends ACK if file is valid
4. Server sends DATA packets
5. Client sends ACK for each DATA packet
6. Repeat until file transfer complete

### PUT Operation Flow
1. Client validates local file
2. Client sends WRQ with filename and mode
3. Server sends ACK
4. Client sends DATA packets
5. Server sends ACK for each DATA packet
6. Repeat until file transfer complete

## Error Handling

### Client-side Errors
- ❌ Already connected
- ❌ Server not running
- ❌ Invalid IP address
- ❌ Not connected to server
- ❌ File not found
- ❌ No read/write permission
- ❌ Invalid mode
- ❌ Timeout (5 seconds)

### Server-side Errors
- ❌ File not found
- ❌ Access denied
- ❌ Disk full
- ❌ Invalid packet
- ❌ Connection timeout

## Key Challenges & Learnings

✓ **UDP Socket Programming**: Implemented reliable file transfer over unreliable UDP protocol using acknowledgments and timeout mechanisms

✓ **Packet Handling**: Designed and implemented TFTP packet structure with proper opcode handling, block numbering, and data segmentation

✓ **IP Validation**: Developed comprehensive IP address validation covering all edge cases (leading zeros, range checks, format validation)

✓ **File Permission Management**: Handled file permissions dynamically (chmod) for read/write operations and created files with default permissions (0644)

✓ **Transfer Mode Implementation**: Implemented three transfer modes (octet, netascii, normal) with proper data conversion and CRLF handling

✓ **Gained practical experience** in network programming, socket API, UDP communication, protocol implementation, and building client-server applications

## Network Configuration
- **Protocol**: UDP
- **Port**: 6969
- **Buffer Size**: 516 bytes (512 data + 4 header)
- **Timeout**: 5 seconds
- **Block Size**: 512 bytes (normal/netascii)
- **Block Size**: 1 byte (octet mode)

## Connection States
```
DISCONNECTED → connect → CONNECTED
CONNECTED → disconnect → DISCONNECTED
CONNECTED → get/put → TRANSFERRING
TRANSFERRING → complete → CONNECTED
```

## Security Considerations
- File permission validation
- IP address validation
- Timeout mechanisms
- Error packet handling
- Access control checks

## Future Enhancements
- Support for larger block sizes (RFC 2348)
- Transfer size option (RFC 2349)
- Timeout interval option (RFC 2349)
- Multicast support
- Encryption (TFTP over TLS)
- Authentication mechanisms
- Progress bar for transfers
- Resume capability
- Concurrent client handling

## Testing
- Tested with various file sizes
- Tested all three transfer modes
- Tested error conditions
- Tested timeout scenarios
- Tested IP validation
- Tested file permissions

## GitHub Repository
https://github.com/Khusboo-REC/project-10

## Learning Outcomes
- Deep understanding of network programming
- Practical experience with UDP sockets
- Knowledge of TFTP protocol (RFC 1350)
- Socket API proficiency
- File I/O and permission handling
- Error handling in network applications
- Client-server architecture design

## Credits
Original implementation by Ashith P Amin. Enhanced and documented for educational purposes.

---

**Part of Linux System Programming & Network Programming Portfolio**
