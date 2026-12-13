Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185708;
	b=wduyFIX3VTlUCuP5Z4vN/UGOvGyUqVj49KF1jwYKjH5E6hQKEZqVSHVE7YIGP4t4GLsF
	 dJr3+Y6fDdbKeWKQkxJiXBtUE2XbHAZ3DQEacyFIYpyk1scweNJWwtk6kdsP1qW1f8vCu
	 iv/yhFPxRZyzWvfCNuFzAKkhbIUg6VWCr7t2YUzQXZolZA+GctAcm1koDlvtUDysOmHJ9
	 IFifjhXkB4FDEUrZLfJxmt29gAjA0/Qa3YFRXsU+1I1y2ONhxMZ47YTYB0+S2Jjpoct5r
	 KGw7ho//z4SPh4KqRdYTThMSn/jBl2YeHki3M32Z96G4UZIcv+8Xzsfwrp88EKcVSoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=HHmOblFzonAWvCTrKJvzAXTLPHJpMNixGAuZjkYx0uo=;
	b=VsE56UvV4XQ7it/oH+xvcD+j4qBfGqgX+DiBzAyhdaeJPp/rpYu9oUNSba73qjl/w1T1
	 TxHUt99EdXC5tEgJaxsE0rgHqC6gDO1/ue3r0+NI3HPd9PN7Lfw3p2agu5RNChTvXOhMT
	 zuxoqCfSgvYCBvZiyLKjuy9eLrENrZ4gQaxVNmQ6CPnYDH1QwU/zXfNlHDsyozJ5EX8d1
	 Tw0nPky5M01oAQ61r/SFq2J4HDk4pnKywpf1TbldcDgKXH9EAv05POvfuYRcHq0GmxFcF
	 8OOTakD4OBnRO09NxRkktnkjaL1cQlDuJsayu9janV9qDtnNdEeIMqJMEtOwV3nwssQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5lLszl2;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B44F606A329
	for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 18:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B44F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5lLszl2
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so932274b3a.1
        for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 10:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797185708; x=1797790508; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HHmOblFzonAWvCTrKJvzAXTLPHJpMNixGAuZjkYx0uo=;
        b=u5lLszl2QPXZC3StyqyDBL2JA2iEpIx3N+F9OcuiIrfE5Ya+hmQCrwkK8xiTTeoTyC
         U0W1UHJCOH75mDErG9zpraofRLMFW349miV1++BFsC3tYoXgGGFbjoFZyKhqdNDMMhIc
         RRAZjI/+0PNIKy5sdYms1pQgeLmgRk3+zjzYBX6OXLztGkUEQmG2aN0GF0tyugu6jzWp
         j1icirrpf+p4/dzG8nFv21Ft3jkwZ3DyiMIrjEgJsj/lYgJL5UmaMmPGQxn0VjGeDVSl
         CZB3pwNI+9x9qRXYi7fXETFySrdv31KHyN5BdNd7fAWzoMHVrQZZyVtvFONbdjDMRz7G
         bL2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185708; x=1797790508;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHmOblFzonAWvCTrKJvzAXTLPHJpMNixGAuZjkYx0uo=;
        b=z4uWRowd3b9GrPDBmwp+46o3wGjoptvzemYbuBvVymA+Xp90HCQh7qKhOpqSCqOTo0
         Yuw6LZy2+iyJ3A2Z+6KJLRutlhbuJCXbNi+opzIy+M/qmfQmM+LfXcSuaHtbby6USYWS
         gG3DSk+5AHAf8Ls2YSKASrdD47bgiQEyGpyA+5QEHA75W1N6dJKQFtE9RwvkKlKUrsZt
         6XfvUKh/jc7JFcN5XOKRjj00aVtOTwgSBAY1ebwCL+SCVzItasLTmRf9IqQ2VLMnA8xO
         74IzS/iRJFxK08fqeMiGluOa4IoCbq/u9yFzt91RwcLv0AhTRUT6kVLvMMZ5zsuT+cyY
         sMbA==
X-Forwarded-Encrypted: i=1; AL+hErEESSEU+7F65B24oEpbb9KfVMQx1y33FtULVJpGNsJ57rbufl4R2CdEUqPi/vqcj/36JDloaVhYHEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+LTumQrq7KEa8tVFIm0Zfw0ZNmiTQdlOlOmAb8OD194aYZUnX
	fjTcG+Q64klh35lohJQbni76m88RWV4E/F9rdy53lurAYzHSAKtK90v3
X-Gm-Gg: AZFdTZeTu0kIsMGDvK1ljIJvHUe6YO5ATTqu1hGTSzvMKo+ztHvT/soxVpGmh87oWTh
	hA/mfJRPWSXGuRjImgwDJOpc6tJ8XM6xmrYWUmnFtc62mMCAMg288Xq2zbs1LC9qyRDHDo9+NyO
	A0tdxw3VfYWkrpOsMOqpub7SJ9q5PfnDDP4uRFwL5bVgx7nsTKCBoaXry+D6exBd8aRqGM1Jftt
	OY1jtS2MCf0Uw22HAIXJwDrJelJJU/Nxq74m+tNFeAyenGjgSyMDMveeQdTk0iMYSNLmGSL6nxF
	3s3pRTNWrDAsFPVcEaftYqXM5BKgPMGWQbbN+RVLhlcyfUMmNwMalYan/0GB9iMdUMkA/xyPzqU
	ycxFxv/GAcSeQo4SM8VJ817CmoJqZGQ47wYsZTlIYT2KZRH415hfkwBT3UasoxFGx2hWOikYCqt
	aq5gGTr8ah0S+Ji3UgeC0q5DEIvPly/6E1kFU7hdam0R4oJbdpoy49j2t/oLayJ9rqz6X7yKdJ2
	nu5eAA/Ps5gtKtEsQpLQsG8QGqZpMkmCdlWp1XhUkbx7/brXuRDJMP4iMBIKIF1/7XIjF2lgM5w
	jdWSRKQAmpbR2OB0JhDoEXx/IOIBxUQOjBM7mu/tutSTAT2sdocyZY6C6VKtgEwts8Jfy7reURi
	+oPC4IIBGfbD+W9DGSXjIFyc2sHYXkZBSEw==
X-Received: by 2002:a05:6a00:94d1:b0:874:705d:f649 with SMTP id d2e1a72fcca58-8e984407a26mr3167088b3a.43.1797185707685;
        Sun, 13 Dec 2026 10:15:07 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff558sm1713870b3a.4.2026.12.13.10.15.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 10:15:06 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 18:15:06 +0000
Message-Id: <DNJT5VR71UO0.2HB75K6PL9N0P@gmail.com>
Cc: "Alice Mikityanska" <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>, "Jakub
 Kicinski" <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 "Saeed Mahameed" <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch"
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <d12c2772-df24-4699-9eb4-6f68830af92d@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com> <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com> <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch> <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com> <13fa3c06-bc3e-4f40-a228-63e0017bb8c5@lunn.ch> <DNJ8B44JLISI.1RNTU4W4IHU2K@gmail.com> <d12c2772-df24-4699-9eb4-6f68830af92d@lunn.ch>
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

On Sun, Dec 13, 2026 at 06:48 AM Andrew Lunn <andrew@lunn.ch> wrote:
> Go look at some drivers. Most don't actually work that way. They
> allocate buffers for the standard 1500MTU. If user space asks for 9K
> jumbo frames, they allocate new buffers based on that size and then
> free the old ones.

"Most don't"? Hmm.
There are 126 ndo_change_mtu() in drivers/net/ethernet.
When the netdev is up they:

  stop the device and start it again          ~60
  set the MTU and don't reallocate            ~45
  refuse                                      ~10
  allocate new buffers, then free the old     ~10

So it's only one out of ten... most??

> You are wasting a lot of memory if you always have
> 9K buffers on embedded systems which don't often actually use jumbo
> packets. Maybe in data centre class hardware you don't care, but that
> is a niche.

That's one driver, not the framework. bpf_nic doesn't pick the size of
rx buffers. The driver does.
bpf-igb is a minimal driver for selftests, so it has one size for any MTU.
It's a #define in igb.bpf.c. bpf-mlx5 packs many frames into one buffer.
An embedded driver can use 2K buffers and set max_mtu to match.
Swapping buffers at run time is a small addition to bpf_nic. It can come
with the first driver that needs it.

It's not a data center thing either. r8169 is in home PCs everywhere
and uses 16K per rx buffer with any MTU.

> You need to show your framework is generic.

It is generic. Two drivers with completely different rx buffers already
run on it. If you think it's not, point to the part of the design that
gets in the way.
