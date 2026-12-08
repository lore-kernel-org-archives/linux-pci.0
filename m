Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696426;
	b=3780ImSxzJ/m5a9Pv3p09yQXjnZ6HyVZCOL6bjXKFjqSiVbC21fW3Oa0Lzl1ymP7LUE5
	 c6+Ib7jX5cnXtyx+mf2HhJK5lo8pwMAx7OBd1b7sFcU6U/pPfANnSCK5pqpMlHneB2m4n
	 L+gRKXcgwTjhotYFRVWFXmyp5Qdx7a3stYb4v+Q0l0rm23slXw03bncRXTs4cJZTxC/oH
	 4OK2hUS5X/92qvR8VP3FZ8duUTw256FYDMbjlpWRmaSqrdy4jGaVtNk4q6akqNXGvQcNr
	 ksaRUbXrT9V03/g8bemdDrhrHWPcUxvtD0pcWxItQYungFUZknGHyIh3c887AdRBeIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZomuqvB0D0DIDUokcUo8lqLr0/2iezD0HpAJr9wy1s4=;
	b=0MOLWQlQZ9RTjmENiXjZX/bEzLqJGmnZzcol24gPA1jcQhZ4zDS9sgGuQpI7XvmdFUru
	 nMifLLgYlEFtIFjS7OlhZlPlFEgtIXZVJQO/u4biorvlupXnlhzRSt5LCGIAETL9QHYAc
	 AHzWIr4th5cd8taG2cvCF/HkBJH0oIPuRZKNqbBaEDRkUKLQDsJVgmtMbeXuSCMUUISTM
	 Wgm+krsaMqI4Zx1sURLraKsn7gjSa7MCdfgD9jjdEH3XrcOQuk5GkXYPPnWW8MTymURyT
	 By2kN94WarfobpchFKSuhls5X4qd4FxSlxJWpAy90D/UJmpOXapsaRo3QExQASCxBng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3NauBRx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBCE606A334
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 02:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3NauBRx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89E4B1F00936;
	Tue,  8 Dec 2026 02:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696426;
	bh=ZomuqvB0D0DIDUokcUo8lqLr0/2iezD0HpAJr9wy1s4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N3NauBRxtgGsmUasKz0eXcY7lXTWpjzvbD41QF8/nNvPsTkf6YsMjUGXcmTZ0uFKy
	 2Ky1EfDkNJtRuvN/GFqGiVv3QaV6XjXByqRmvpYs15a/7GEe1GWkA8UXs5MGiLIYDP
	 giAz9L9EDzZq/FYyW+fa8AxqI/6eymSnZqL4BbUyY/RVvRXDasn5rn3qeCARx17Ksi
	 QNSZBJ1iXbL7aSOg+5orOuvtGyZ6M2gRskbJ2vfKhNf2jLaJHnZAGIrRSDCyDGoHq3
	 SN3qrUDJfd/KOl80idHxMWxf0tUfsVOYwY8X89TQSf0QloBoOV3/FCB0Yql9nrTbfy
	 INSLJ5+YsADVg==
Message-ID: <sashiko-outbox-255604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 02:20:26 +0000

Sashiko has finished reviewing this 12-patch series:

- Patch 1: no issues found.
- Patch 2 ("net: bpf_nic: Let a device reach the arena and nothi..."):
  10 potential issues (1 High, 9 Medium)
- Patch 3 ("net: bpf_nic: Add the netdev and the data path"): 5
  potential issues (2 Medium, 3 Low)
- Patch 4 ("net: bpf_nic: Add the PCI driver"): 4 potential issues (4
  Medium)
- Patch 5 ("net: bpf_nic: Register the struct_ops"): 2 potential issues
  (2 Medium)
- Patch 6 ("net: bpf_nic: Add the loader and what drivers share"): 7
  potential issues (3 Medium, 4 Low)
- Patch 7 ("net: bpf_nic: Add a driver for igb"): 5 potential issues (5
  Medium)
- Patch 8 ("selftests/bpf: Load the NIC drivers"): 3 potential issues (1
  Medium, 2 Low)
- Patch 9 ("selftests: drv-net: Test bugs in a NIC driver in BPF"): 5
  potential issues (1 Medium, 4 Low)
- Patch 10 ("net: bpf_nic: mlx5: Bring up the firmware"): 4 potential
  issues (4 Medium)
- Patch 11 ("net: bpf_nic: mlx5: Add the queues"): 1 potential issue (1
  Medium)
- Patch 12 ("net: bpf_nic: mlx5: Add steering, RSS and the port"): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2-12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207205900.4033=
348-1-alexei.starovoitov@gmail.com
