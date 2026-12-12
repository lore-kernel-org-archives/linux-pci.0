Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041063;
	b=XNnIEDtQhnF8TsheyrdfVrsPWx2fITJQKwZ9fQDg4vdgYPJ4AVZEzWX+pD6udzHIgC3w
	 1J40Onhk5LkmmbtS2VZIP6AHTiTa2i0tv9zMq5RolHFYw2K6asRUCzRDeFSq+DK0VAgCt
	 FKTFU7sakYPU999Otk6sAAjpXyf9a4JEBWsYdjGFsIRqVOuqsCYDRgRda3dlVKsknrURp
	 1K2Z31kZO1nCLXC+rJG3Tsti4WgkioTVbt3tiN+tImN9fUTrQx0V1XbM2Bi0StzAKRrka
	 B51iQWfxvtqqI71lrZhyDcBNb1K3as0lvDYHc8VcoEdjj0hKAEH2eC/Huo9JPYzSZYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=et7hbHlTXs9GzfMegHF3bHJaV+nkG1s/Jkqe9FDjCL8=;
	b=wR0AthThG6QitV+R01/68FLt/crpdLQrAytibJQcxa5bvsy97CjA5jJW8nukn0Gul0PE
	 K+9hla7RWGgxiVRYX0K3uuKE69q6tVjM3bAPFWlDeiMuncJ5G0RKLKnYmEC6va1LaVyZe
	 HFb99HqrdEJXTItLcaGYK2ANOWeKjpmYY2PLsE7SRB0JSiTMfmhycGwYQ1hm5/iUpHLog
	 GzK1VmoO4H31qCWhhEegHSDkyrwIBVq6o68IOhEbzS3uHzwGEFJCfoKrcLwA89IHP3h0X
	 gIT5LCcszYjs+6oDS+TgGU1MF3iuj02bAFDYE9pg38BvtAEjGqiNJ3TjisEhnHrERfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXCrZkE1;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F537606A31D
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 02:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F537606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXCrZkE1
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e8f515955eso570986b3a.1
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 18:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041057; x=1797645857; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=et7hbHlTXs9GzfMegHF3bHJaV+nkG1s/Jkqe9FDjCL8=;
        b=rXCrZkE1ZZWMBmGDc5f1747lwsFPthxY6Q/d7ivm03ANJSYCMlIcPNf6SmfZhQXUgq
         aEbcQWQkoXMUm4bFKdVJpNPj0fACWkH390xCazTCjA+6kXF93VoujqagGhqOM5RUaHZ3
         Fazk2GfV3nk2sApS37h05sY2oRdD216ytJy95nDEC++i8Si2foC1FVTNla7H3+RzA4a8
         x7W9sQeZVTEc6WGNsyhKIYyFLnktvg/M3ZN18kCcVoERHdLFs1Xu6gwvdS33su5cqkB8
         ojQJv4zE6EIILQTfv+3EgTOnUa1WpMO6peH93a0KchKikWmmWImbx1tlHQEPk+k9pFrG
         6zcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041057; x=1797645857;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=et7hbHlTXs9GzfMegHF3bHJaV+nkG1s/Jkqe9FDjCL8=;
        b=pT4/lJ3eSC/b6Gc7QxY6x7aWEnoGNIrRp+rfqApCF/rxr8/9IrZNp6ihs2Ez9J2jKW
         eRr6gq/1uhVmbVXRyRlqiR/y9vVL2SQowShin5AM2K6pnu4YVIwTQrpUz1VvYPxFpb+O
         RBjSWGTr0dTTwOubxNTwnItETmZkbq7Tp40D9R3B/iBCIoJ+fKv72zu2xhnVQ2Oy1FCQ
         VjjfXIufqCVLjEemM9nz3692f0/PoqGF2BIlCMAKsPrsslXZz5lyaTTxmXQUfcWuPk71
         GNn8QHtnXruLB4ixbMR3CUgxQqiBsz7Srs7rlRf2q2ULHXn8M6bJZttSX7h7VO1066ia
         KbTg==
X-Forwarded-Encrypted: i=1; AL+hErHGZK3ZPiU79uGeY6a9nVYcU8mVIlv8na1Pf+Pokjfht3Df03EI/Wblu3bkCaSag0atEchXyHJOH54=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA1VS3nlHRLdrtv2Ecal8u6Z53zow8f9NPXb8Tgk8VfhopCoQB
	OpxaRkY/w84i7Y3JS4fw+APMgVr/itdro9JfHpMGKRIH0/4Zyuh3WpxF
X-Gm-Gg: AZFdTZfEzosPOChEKyLaM8ogl5dRORIMSf3c0C//FiR/4NixkvKt3xGxekvltuW+GMU
	JpybX7UHZ3c6dbFqLHTVzLSYGOCGY4POKrRfZ78r1n5UjQJaza6/rQEhUq1V3SOtrR3jCeoW92w
	m1Di9wtz4kNi/vapyAxs/34sgIteae14NhyYEAG7CPwFfU2IHJqCpJfPQHKLLTW+FCWjQixNNXa
	P20/hCXo7zoaTGo5iEu0JLJkNueYcZuqgWxTk4YSHW/b5bZahClzsRvBfpvdSIw0yJ9M6a22Roe
	EMIWlOe9awBGqV52sz5X+avNjupIBdxkWpcERrpvU8ej/nXjcW59ltZGdnaSFOfztAqfxBiKeiD
	0ZAFIBqCor2hpAxo24dAU6tBvaq6S0i4lqWZo4xGy7oW68PDfWHRiNVf3pAPqD5d0wbd4JLKCeM
	WR8dJg1FUF8frKmf8Lvkg53CrKFrACeGo7v38tx04QxQRFb66ZGL2Ud+beH3+IlMNQiN9Lqm/Bl
	JSJrVYgK8knlKx7wxCejGx/Fj5ZhtWvSEIstFznUTeNOvgGibsOxubJT/PIfALWK0zPXfL8N4OI
	WdHnkUyjHfquBYhK/8ZRSMfgJ6OYdLWm2mGh3uACRxIoWmrz5rrEa+KFeJE4xa4abL2pdROJdge
	BY7mIP40LlZKHO3ei+skdFCg5JLBfpQ1HNBJHcLWipIwvwF/XDLuNFC8=
X-Received: by 2002:a17:90b:2f84:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b8e063afc3mr366404a91.24.1797041057132;
        Fri, 11 Dec 2026 18:04:17 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm5992628a91.14.2026.12.11.18.04.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 18:04:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 02:04:16 +0000
Message-Id: <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 <saeedm@nvidia.com>, <leonro@nvidia.com>, <tariqt@nvidia.com>,
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch>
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

On Fri, Dec 11, 2026 at 03:52 PM Andrew Lunn <andrew@lunn.ch> wrote:
> Do NICs actually crash the kernel or corrupt its memory? You say there
> have been a large number of fixes to drivers, but how many of them are
> memory issues? Driver writers tend to get that right, because it
> generally works, or it fails very quickly in obvious ways. Moving
> frames around is the boring bit which just works.

I gave couple examples from the last few month in my reply to Stan.
More broad over the last 2 years in drivers/net/ethernet:

  the log mentions                               commits
  ---------------------------------------------  -------
  use after free, out of bounds, double free        ~185
  NULL pointer or another oops                      ~190
  lockup or deadlock                                 ~45
  all fixes                                         2136


> I expect the majority of bugs are in the rest of the code, the bits
> not actually dealing with frames. How do you plan to handle that in
> BPF?

It's not about frames. The bugs can be anywhere within the driver
and they're all contained, since the whole driver is bpf,
not just xmit/poll().
probe(), open(), configure() and service() are there too.
They talk to the firmware and set up the queues, steering, etc. 
A NULL pointer there restarts the driver.

> How do you plan to control the medium? Are you going to add a BPF
> binding to phylink?

Not in this series. igb and mlx5_core don't use phylink.
mlx5: the firmware owns the port. service() reads PTYS and calls
bpf_nic_set_link(nic, up, speed).

bpf_nic struct-ops can be extended for a card with an external PHY.
It just wasn't necessary so far.
I suspect phylink, phylib and sfp will stay in C.
bpf_nic will interface to them.

> Driver writers always get flow control wrong. The bugs don't cause
> crashes, the hardware just does not work as expected, the wrong
> packets get dropped on overflow conditions. How will BPF help with
> that?

If you're talking about fw bugs, then bpf_nic doesn't help, of course,
but iommu requirement makes things better, since broken fw
won't be dma-ing across the kernel memory. That's of course
not bpf_nic specific. It's a combination of tools/mechanisms
that bpf_nic adopts to make the whole thing safer.

> How do you plan to interface to ethtool?

The ethtool_ops will be added into bpf_nic, so from kernel
and user space side there won't be any difference.
I have a working prototype, but I wanted to initial series
to be minimal.
