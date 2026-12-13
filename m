Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185829;
	b=Dvdtxfw+BA9PpYMSGqws7W1JI6s/hDVv59HTYPa1QVMLoTcKVXKwheDlfvCl8UFGlM4/
	 13UPCCKLTkI4KI/aCe1BTjDE1m0MCyNti+2Es0UKcp3AZ61KGeSwfC0Gxw9XK9DbIW4bu
	 PtSYQC2ZZzHo6bblj9aTu5YS4fFBIsdqRYkE95QxylZv3/C+MPc3eqRcD74Ts/pzNuYZp
	 lEqqclYSbQ18bz4e44/+ENwUE8yMxa2iMSdm7IrarrBv9U8lzfJSa1fj7vNr3WIhzF3Fz
	 ZXpKzp6Zg7Cq9t4eZVY9JO7TH7wHZ7uhO0VHnm1L7kBDMRg7+/8cJ0kVOH2cP2Xt0fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=TYqXW1G/Jsu033SsVOWquMj6I8Q77EkatmG2uxBY0SA=;
	b=wkadqGCBAXdH0bb+MTLjdJI+gDAWaW799edg2dtP+0TT1X/UOfZpE55U0ebQoT1f5lgs
	 n9O33TdGl9vc/ugU/rJLwKIVCCr6LTbHdw6iGD6iC6AUVLW07mwWphdeLDyakbEuj8/GG
	 syW2mZBM0DPNvzlT3lNguJ78Vmt4XFoSpG5dhodncQEiTg28cE2s1jCWi33JgC4AA/bMD
	 xExswDqMcGXfmDvWYVwuuHMmxSrT9aFFdW00CGKveIDMSSpsUBnIj3idVDo5kuc88udFd
	 mJdLCr0av9YZvEGRyiJVRb7m0uARLUsOjfK2CkgUO4R0W37E9y9jmaKwiJRpUlezCmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Adx3otA5;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A42606A327
	for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 18:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A42606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Adx3otA5
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f01f296937so22043975ad.3
        for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 10:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797185828; x=1797790628; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TYqXW1G/Jsu033SsVOWquMj6I8Q77EkatmG2uxBY0SA=;
        b=Adx3otA5wENAW6zRO+4JMk2R5y93qMD689TiD9Xnrdx07LFTZ7MiJvj5S7ew0XEB4I
         xTVDk3MeXLmy0vSZWzWPFi2++t/wnX3FAFV+A2fyva84TlRPdc/EXJg6BetxXsdEvUxt
         1iqFH9OnbiODqQyv3ZdeikEqSTNUrAGJqKtEOEMlbDzFGkTJ4kvREmQR2Bphx+dY6S0j
         KXdvrbW1fcCcc470hi45/AT4J1JY2lgbWOj2Tjblvy8If8AdJh3rRJAm/eNWiJaUDrfr
         OPE0//s+MBe72a1X+8FsKX7l9cOv7qrgprR6oxm8bbTvVY1OdnqG0IoAfEnbpGr7nIN/
         GQnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185828; x=1797790628;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYqXW1G/Jsu033SsVOWquMj6I8Q77EkatmG2uxBY0SA=;
        b=MJvexHg2uKVl2GymI7WBSNvpjZzaA+6KgoC3doB9P0MJfxSplbtCSScXGREXifSqg7
         Qfb0dNfrYfRAM2lmaXVfH7ICE28P+xEQOPEfO5w/2dbD/mx7ax19wkOeI/rEJM+Su2vH
         BlSttL/Sq+LKseiRjlQGAttybldSjT+Ijkj5Yc8lyglm+Z3aOc3zHV0oySBBvOcKYUiP
         CPI3mklD5n/iQPV56Q2NQ2hlmGnWFdK1Xt8Z76cP+ceZf7nOvJ9hPj4DKXjg1z+Par5+
         IVP1BH8lIT0NPWE/H5drpYQvY9xsi5A8QWEJFgZqaAy+jvXxfRxcJcTNBEkBVElzgAjr
         zbeQ==
X-Forwarded-Encrypted: i=1; AL+hErFoVtqyfA4GD2nuG0IAiJfbEovgfgjIib7d0DlNtIsefCdUPI0EFokfIUUImfyWJFfDSqPTuJEm1xA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw4+j9bum559ZB1GVNLN6qVcOrVOnDKS7dndbSwiaYuBkW0zbd
	uYD6uCqUcp8Cvu1AtwgTTD2WiOPRPn/pn/MM1R8NqNwUlGpq27NfFDSY
X-Gm-Gg: AZFdTZelCJTY1SIsC4mQuiJUcfbm7KxaF7jDp2qR6b6v9qo85CY9V7Hh6IvOZQ5Wex5
	8viDrOSH4eH2TMhXtcK/ES3HOhtWjCZ0Ny2CAtcfd883UJq7JksOPLrwPdMkRhoF5z/wjS7PLnq
	kVWdbWioHTpc5Cl9YzUW4cKr4xezuxtcQ68IBtyUy3OhzMzRmzhKw9LLb33KHb6ujvzr3GJhUyf
	fyLKZL83YMlcX33lkko8Dx1BDSrz0akav6GdOv7G7e0vY6ekCoUnyu1zfiDjOxrfBve7VDGMQbZ
	YD7fAJ0EA+c+8n5k3uBNuIGxg5u0mdNOISLPi2Wln5eR4jpsh7fK3qijYqpzhsfODoTx6rw6uzL
	CFJmWOEUYu49qSgc4tv0vc7Pj+cnqHXQwRe7cAbSzNH4im4jN+Fs2+XoGzywI2EuUghxc0BRBJh
	/K1n1sDfJQXKdHbhzxq/lTq3UuMSWl7IUUgslV05tuz9wL+/TRbIuK3PVnqiUlqWxf5BwT8QYFH
	6e7BedoxG18Jh7qRWCUEF8Dmym3OGiusn6jevFh/jlWK3qiH8gmOHDHwcMuNcX10vHaENItZAvM
	yEzGEbe0C5gD9xtHQFMCIQfoWaXrlG9cnp+DbY0vCOv7p+fjn8HC4yJ2S3Xq7+5+uSOs+NbmrkN
	TdPlGr9Q1KBo3MWImB9JSqKRrK/ZjeAM+Ua8=
X-Received: by 2002:a17:90b:1a8a:b0:3a4:b0f3:6597 with SMTP id 98e67ed59e1d1-3b8e029200emr3918671a91.0.1797185828121;
        Sun, 13 Dec 2026 10:17:08 -0800 (PST)
Received: from localhost ([153.61.198.249])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm1378083a91.4.2026.12.13.10.17.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 10:17:07 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 18:17:07 +0000
Message-Id: <DNJT7F7P195Y.2582RPGV96IVG@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 <saeedm@nvidia.com>, <leonro@nvidia.com>, <tariqt@nvidia.com>,
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <cfd8f037-3987-4144-b1a0-fddf14849475@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch> <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com> <9ada54af-60d8-457b-9fc3-6b4ea1ae671c@lunn.ch> <DNJ8QPPJOSD4.JM1R6AHPUH9W@gmail.com> <cfd8f037-3987-4144-b1a0-fddf14849475@lunn.ch>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 06:40 AM Andrew Lunn <andrew@lunn.ch> wrote:
> I don't know data centres too well, but i expect those have enterprise
> grade firewalls protecting them, and a BOFH maintaining those
> firewalls.

A firewall doesn't help. Untrusted workloads run behind it, in VMs and
containers on the same host as the driver.
9a24799e219b: any user could crash the host through mlx5.
2156a29aecff: a VF could make octeontx2 write out of bounds on the host.
No firewall sees either one.

> End systems, devices in SOHO, homes etc, are much more at risk, with
> maybe just NAT protecting them, not much more, from whatever is going
> on on the Internet.

That's an argument for bpf_nic. Nothing in it is specific to data centers.
A PCIe NIC behind an IOMMU in a home PC is no different.

> The point is, you need to show the framework is not specific to one
> class of device. A USB-dongle would show that message passing
> transports including I2C, SPI, etc are possible. These are seen in
> automotive networking.

No. The framework is generic. The ops are what every NIC driver does:
probe, open, close, configure, xmit, poll.
Rings, descriptors and buffers are up to the driver.
igb is programmed through registers, mlx5 through messages to the
firmware. Both run on the same ops.

This series has shim for PCI. USB or SPI would be similar shim and kfuncs.
That's just a bit more code, not a differenet design.

XDP landed with one driver, mlx4. stmmac got it almost five years later.
No USB driver has native XDP to this day.

If you think the design is not generic, it's on you to show why.
Which part of it cannot work for which device?

> stmmac is probably the most used ethernet
> driver, since it is used in so many different embedded system, and
> embedded system outnumber data centre devices.

You asked me to look at where the bugs are. In the last two years mlx5
had 47 fixes that mention a memory bug, ice 22, idpf 16. stmmac had 6.

stmmac behind an IOMMU fits the same design. Without an IOMMU a wrong
address in a descriptor corrupts the kernel, whether the driver is in C,
rust or bpf. That's a limit of the hardware.
