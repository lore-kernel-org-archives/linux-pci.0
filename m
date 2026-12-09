Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785242;
	b=vlhfrx8VUBEwuusTM06bZoxvXKwBGK14hn/ojPhs170zmXD6KvDHA9Xl8LsRDgvzP7vn
	 cOfrrTVuTZXmTxQQjGTJOr6IT4/kc9E19llaMpijhGMQXMqikPxEw5CyXKth3D0/Oo0Ko
	 YJTe3VaejDi8HLPzwfSvEMALMCyy3YtSFguFepvhfE+ZLDPmVx8pi8ALVnswAsOM7BW92
	 mz9exJwFDs6P25q2RT0QjiP7YsB+x/AKEpEcQPTv9NmJ9nMWxodaSYq4pyNElkWbsM5aL
	 JXWq78B4ssiQ1SvdLixGIpwZcYTVNhaxdACqejs2vdITOPTSS2IydIHVFnYj2vWY8JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=VfVmMfyIYGM7DUEELa33BSqOnNebZ1bMx7Zm7XziZYI=;
	b=Ta6WqQZh+q1PeQHvM8kkAM5w9doyCXsn7UcskLpiWjDB6YhmjUSQE4uOaozr9meRoh52
	 or7adWydiGLz4r0NLO8lXyH3MrDxKr9SxpFw6zjZhA9HWwD3gpiQBIVjvKjKdFGkzYYa+
	 5loHwKqi18G2d73CyfqTqUgcCBossf+oItCJEkERHLBcGbd/5mF5MZRYT8RhZAidU0xf+
	 Pp7md72yoneAPYQI1MksLE7sL4TdHWeEN1vVQ6KYfjF5VNQER1tfjsGjDZrNnNecJhsB6
	 ONcLrXPa8Y4+hDAnp4ijYi7VNnQ/uk+TWWHaOSolN8MQ0H+HT3cT14zQdJGiE5AxHvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rP3HdoHP;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5EB606A330
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 03:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA5EB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rP3HdoHP
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f07a960666so2772435ad.1
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 19:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796785241; x=1797390041; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VfVmMfyIYGM7DUEELa33BSqOnNebZ1bMx7Zm7XziZYI=;
        b=rP3HdoHPqra0AbonJ+lv1/Ktp8oTNrqx+cC0odQxYjmXR3k+kuAvXvfv0Rab4rk/r8
         qcchEjk5eWsvD8XtLZQyEszCVvMZ9wt0Cfjy5nijhglNk8EhCOxhBCxJQaS7FN5xVTwm
         0ZSst4MCvIVFG/bWxcMuewVYcBigPlVHj+tVj73xmQPDFP1bkmy9Rl8R8nhIR2vhFXBM
         aheHGra2juxwzy/SUgMcPVDciQuIdcFZOgXZuXBGTAlQtjI25CDOCKjrMQCZtRl2xSWH
         jYkPqKoGsdKzIjJbvK9c1Ti5qDTRbBchIIeRjm0bTSRbU2xCYlvHydTMaJFgblQBvVMV
         742A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785241; x=1797390041;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VfVmMfyIYGM7DUEELa33BSqOnNebZ1bMx7Zm7XziZYI=;
        b=btYJcIBiyAIYt3EtHb2tm+TGsMm2nsPSAEYOC3mXtHxPoh7eG6PyUZShInMV7hqEsK
         7PQcUVoh0sYjJBpH51CdhxttIddczwriP/cerPTPBKVEUyEqJ3JnFEgH0hpEtNC9f5ic
         C2AUXSrAHOni5kMvvjeQoG4chR2P2+cNHDk8s5ZXEFVd972qmew8k4vZUve1OJSuwf2y
         V83L9r5RUF3pkOhV68j36XKd23qYrZ/0UR0CPLlvEy3yLW14gAXHwSMaf/K//2iv9Lm6
         pckOUap3YHdoOW9XbrgC/OifT0WtO1x7B3cSLmQDQNgsAxINd9f/IXWI4v6HARbfLCss
         zHdw==
X-Forwarded-Encrypted: i=1; AL+hErHmuIDWV9HC3AGmhLBBPyjyMpzx5e6hEPFiaCGP6daZyVYUu5A0QI8i81q4LwcsHGxiF+jccB9sayQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJwLjN2B2D0dxy9ac8lT/lylL/HGVjmi4x4zIELJXWlPSHbPUj
	+yDXkIept4SU4PEZS8aCU8K2GLR08nS+HBKvwC9DE0RId1IMnMd/OukLaRITFmp5
X-Gm-Gg: AZFdTZcJ+C6tkcvR3bLKpnO3c/b+ct8s5IoT5GnwJFlD+wQNrbSPqhrG5cNiqo9Hq7y
	otf2zGt5V8LeUuCE0VIxtOswxkBXsShu4E6fgQxTLntsbd6rwXCK6pwZO+ArunQZcbRbVnegvXV
	tDh0W9nhhT0wPKWSb7wT0Clal1xhsFVT9mc0Z6ZBZR21WUZ3RCsAeRZswIw0ywgC2iZwYD0rskr
	GwHS7qy7a5ZTEBEpYqqgZX2Gg8Z6x//vyCiQKo806Xelnm7RkqSFLxQuRQmwUYPU2eyuQv1S+gN
	RsBfg0TTt/Us0IQyUjIztuNEn8Ou6//49pHyncLl7NQO0FQGwhMCB0KI7ege+wbt9+F8JJOx+dI
	KT5eyM2Fh3ScfHb0ziQnf0sefvB+2HwVkNNM2e6BuqcXHbZUMT6YEaeo3cYpNdHkhe0iLSvR9ob
	kNbfisduN9l2lq/wXxlyrdq+wmPzv5eZFCSlZF5qcQbUz1jcM4eHw0AILSOiyub+3Nr0M4rt3Ig
	PyJHLa040ndT13vPd3YNC2s3RbYkODiWEZwxmQc6cgD8wWsjumMJkojgZfJvsMD2Ry7VnIAgZvh
	CY9FDqoxicEZD2zEMrcf3gstKByVWg+RFRs8XNUnKzGmoVqGaP0NLwMs6mf/BL7KMK1A3G36Pfe
	TCWPkjls9oOqROvUYgvrHFmH25aM43hDT2wk=
X-Received: by 2002:a17:90b:4e86:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b86f102448mr1904254a91.9.1796785241165;
        Tue, 08 Dec 2026 19:00:41 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b870ade415sm1567752a91.14.2026.12.08.19.00.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 19:00:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 03:00:39 +0000
Message-Id: <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Alice Mikityanska" <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>
Cc: <netdev@vger.kernel.org>, <linux-pci@vger.kernel.org>,
 <iommu@lists.linux.dev>, <torvalds@linux-foundation.org>,
 <gregkh@linuxfoundation.org>, "Jakub Kicinski" <kuba@kernel.org>,
 <bhelgaas@google.com>, <robin.murphy@arm.com>, "Saeed Mahameed"
 <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch" <mbloch@nvidia.com>
In-Reply-To: <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com>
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

On Tue, Dec 08, 2026 at 03:10 AM Alice Mikityanska <alice.kernel@fastmail.im> wrote:
> I see that the error handling in this implementation is different from
> the mainline driver: instead of tearing down partially open resources
> and reverting the "open channels transaction" to the previous set of
> channels, this driver just bails out (and then the BPF-NIC
> infrastructure resets the NIC?). That's an interesting idea, so...

I made it minimal, so the patch series are readable.
It can be anything.

> Ccing more Mellanox folks to open a discussion of pros and cons of each
> approach (maybe the simpler one is worth adopting in the classic driver
> to reduce the bug surface? maybe the simpler one becomes not viable when
> there are more features in the BPF driver?).

networking folks for long time has this philosophy that
change that fails to apply should cleanly restore the state and keep
things working. I recall few debates from the past where some
people argued strongly that it's impossible or very hard to do
while the other side put the foot down and demanded transactional semantics.
I don't think it has to be such a hard line.
Imo the simpler the better.
For C-based NIC the cost of reset is bad, since netdev goes away,
so I can see an argument toward recovery.
For bpf NIC netdev stays, so simplicity wins. imo

> with the guarantee that the traffic will resume. How would it work with
> this simplified init sequence? Does, for example, the admin's attempt to
> change MTU to an unsupported value cause a full driver reset?

No. The core refuses an MTU above max_mtu and doesn't call the driver.
There is a reset only if the card refuses a smaller one. dev->mtu doesn't
change then, so the driver starts again with the old MTU.

> Would the heavier implementation of the classic driver survive within
> the BPF complexity limits? How many features (hardware offloads,
> different RQ modes, XDP, etc.) from the classic driver can be added to
> the BPF driver before it stops passing the verifier?

The verifier was rewritten twice in the last couple months
Most of the limits are gone, including old dreaded 1M insn complexity limit.
I experimented with 250k lines of BPF C that JITs into ~1Mbyte of x86.
You can write pretty much anything you want with bpf arenas.
