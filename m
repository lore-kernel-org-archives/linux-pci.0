Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126875;
	b=uAhF9ImEpsOi+4v5nACp/4t/nF8K66uPn/yc13Oe02fwO4FvLKhTfq98l6VpNNffAQ7K
	 WZx9s1KeRhrcwoJBeSxxwEGL3fQv5Y3dAPRY5gII5tgAObgd3sAg4B9Ny6WxPpTNnf281
	 KIocl7/ZHSF0jEZsqRdRFqrtlt83rUcWxq/yVccY19Rqohn6sl7EKVC4S2sWI1cQRT+pn
	 AlhzfqrcfT/ONKNzRp8kJ6nV9tLQM/1XgB8R8DjjtxotMSbO26a5o22nK6/HbsNnkR4R6
	 65d6+j8uysN2t8zjEapa4ZPHpNO8QkFKsxVGwJto6PWON50COZNI87SE1durTZBd2fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=BbyOzSrwYICJFCKbA3R8e5bgbj2MrY9tTKuqnSn/a3M=;
	b=x9L1cB0ls12N9DpThmUxvKRG5jU97sxr0+p9peN4PQfBdvGpV/EG0yOigQEJZVOyNOL6
	 OR6xeXXyI0FcBv59DuMsj/G8wfrKwZ1L25DiLsR81p84klkcadxxgHw1sJvz4PuflFWxX
	 Q2AX1HpAjJS51l6BlMbz5omzocIubwARTfEBisEVOU1By4zUibydux8SNWIYRNWHvLry6
	 txoeo5Z+aiV6QcbTS8eaNogWIUusduMOzj9tQE/IZWMf7nG0s7SbGau42nleBhADuVljY
	 3qnaFrIUSuGxUlHWlhZPJ3m5cNEJc+6P0b4hrN1/pDQmCFkO6GxisisfAZm/KclMpzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahU6SkyX;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34AE606A33F
	for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 01:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E34AE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahU6SkyX
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f045b921caso12962705ad.3
        for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 17:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126874; x=1797731674; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BbyOzSrwYICJFCKbA3R8e5bgbj2MrY9tTKuqnSn/a3M=;
        b=ahU6SkyX9MEMVveRSa0JZ34N5z7yPN5rnTTEJEnY0Mwv/CdEtOPJx3HHuHTt/PkBs9
         isrPFPdD9YHLrqYmzcS6/nwPjxhmaLq+3pVOZlXv0jiNduw7EeOXKuFwoaRD1K008Frf
         rtYG4ftn41Xwfw1VI0LuTzJrdroXXMpB2gZwjsbdb+a5bG3fxGf8YaR3xpxfzZQGHfaJ
         PiEdlIBbAP6G3nHQPjiXQhTGZYaJMRj6jygAOFf/Yrzh4c1b0zkELCdANQ6iync1tAxh
         8J0xWHtdn4XDMcMf0sr006eiO4i3EOKHPoOKYHnIQI33Ie7AGgg4fWon3b7XNrS+rWwD
         zbKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126874; x=1797731674;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BbyOzSrwYICJFCKbA3R8e5bgbj2MrY9tTKuqnSn/a3M=;
        b=XOZuuAUYE9c5Hmjcab+dTQbNaC/DyNXXFR7mNlg/FWFTmf4SrF/aOhOeZ8KYhK9H6C
         rQwKYKzsnr3QCxooUV2fwTRHvRmdVXr2cqg5/YLGH3bxPDcpnIC90kFaMkheg+DHz0IP
         QcgnmoVyLb2ZNSg2nT4y5ljxquigEzf4bFg+d0KQ1HoPgfz917ofSmeCVShPZGvoKtEw
         geJUoGHxx0e2A9vs7Zku/mxvRjR2Y0f96HDKlhS04KLteAG0JGvYLvOhXhIkMFanub1b
         ltFYgXbcG/oOujpyoEHWeoPhmyVEiE2XFhXHhAfKnEEEt4jsRVLMvUPGZFtYLnKxEbAs
         tpeg==
X-Forwarded-Encrypted: i=1; AL+hErG71yV88McFrCCWH8CBzxzwe5b4BTK/iot9x+KG1ToJwybTkiy4fk4zXlTROckxxnpFxpmWiJBYtQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiOfTmdA1g+Wi0XaiOIz6FgW4Vz60DLkPgwkBBRgk8D/NFhlO1
	k7grv0WCuFHcH+ZVabKGNCx7szkTM8Q4DiwJgNLAc2cMbm8FKSwwuMON
X-Gm-Gg: AZFdTZfZfruPuM4+IC9e9fyJrA3/P9gHdQnYmLj4g2o3fAe5WuakfiU/X53EEXZNFar
	KwwUyMWLLuXF+Lxh7bGFSNhMLoykkxwKWa4JMAzpM8sMnZRowbH+qpISDe3GDTOfuXrpN8oGZZw
	Bj9jczLmw3lirnZS9nPIi6JEdgJP3B98U1tmissU7IQ1u40efZD8edWUWh0G7J1Hi2B9EYm7V6x
	bpteZxXXctAarQbyj539n1bm5pJGLXekdXrF3qc/gAg812zJvhiLHn9yo85gvL13od/r89ezjg9
	bvy0cW2aseKI0BKuoflm4z5EFcFcVR0VsbXGRw2enweO72H+Z7B16svR0vToZESgHUEwEjIBWs/
	lfPhbtEIENxWHdsBnYTF8WK03MuWegcvCknxnikMJFhKbuXNaQeRkArkOsXeXG1/2CnbfEqF7iF
	CzC20PFsvvOTYFfxOYQuNRjHBx02d948m7BKvZRhlf0d+ekxH9lu6ZqS4U2qo1tT1bPL/3Xivkq
	xJvK4349IzaKU96qCqyNyWMrazi42SbBKXmgij/94I/jI90SU+TIXKcYON4gAfjUiS0hxq2CEzY
	TXw5B49sjYgPUIuhwUoX3fuR0+kFVRomnrwjo6GkVJ1qGl0NGK6QgrANX8s61Tgk10Ftkh+5J7I
	bzLhN0aBM9cpyapTHfS2c/xt7Ar0jDc5MJA==
X-Received: by 2002:a17:90b:3f10:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b8e9d2c08emr1854160a91.2.1797126874104;
        Sat, 12 Dec 2026 17:54:34 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4897a2sm9833947a91.7.2026.12.12.17.54.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 17:54:33 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 01:54:33 +0000
Message-Id: <DNJ8B44JLISI.1RNTU4W4IHU2K@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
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
In-Reply-To: <13fa3c06-bc3e-4f40-a228-63e0017bb8c5@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com> <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com> <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch> <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com> <13fa3c06-bc3e-4f40-a228-63e0017bb8c5@lunn.ch>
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

On Sat, Dec 12, 2026 at 08:45 AM Andrew Lunn <andrew@lunn.ch> wrote:
> Which is an interesting area to explore. Are you trading one set of
> bugs for another, or are there less bugs overall? From the users
> perspective, the kernel cancelling a bpf_nic op is a bug, even if it
> does not cause a crash. The MAC stops working.

MAC stops working _for_a_second_, the hosts stays up and TCP conncetions
surive. That's a big difference.
If the bug fires after every restart then yeah,
the MAC is down until a fixed driver is loaded.
A driver in bpf_nic doesn't mean that you can be sloppy in writing drivers.
It prevents attacks on the drivers that developers didn't think about.

> You will need a fuller coverage of the API calls in the MAC driver
> before you can answer that, one that allows you to reconfigure the
> rings, change the MTU, etc, which then gets you into the territory
> where you can see an ENOMEM and need to do a role back.

MTU change is already there. It doesn't reallocate anything,
since rx buffers fit max_mtu.

Ring resize is not in this series to make things minimal as I explained
in the previous email, but since you brought up it again...
I found an example to what I was saying earlier: "It's hard to test"....
i40e allocates the new rings first, as netdev driver philosophy demands...
year for nine years its ENOMEM rollback could free the live tx rings and
panic the kernel. 
Commit 4957f668681a fixed that last month.
And i40e as bpf_nic would have prevented the crash. See?

