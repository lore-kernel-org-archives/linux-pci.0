Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677121;
	b=SRNe6Nkr0wEc+QBSx8Mp6/Nsga3JMBQZ0CwsUCZWljrPEXBjBfTdr+7uGeHcMp1OVlY7
	 MwX5+8ickYLGfTrtD9UpPgtGRi4lK+kXDx9dnN5Gh+g5Mz3c/JqolczyivljY7Ev7YIz9
	 Ufa7pcTt7riIQIoXcID0CL7TiyYIXEIKrYOxKmJncuq5OYlDi61vEjbuJvO0WzXDEGXoD
	 002uIsx5uptEt0eBZXLZJUpRTAQ7Ha+iuTCCA5V+fB8TQ4mGXTcnJJj9XbAmH0nkDHxX9
	 guzoSerGa8HAdv5fATd65jAfpdYegAdNGfmYTtIG+R2wegxzBqRwBYPj/DdPpP8zsdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677121;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=94ZR+Zem7bZSXVcA5Ebk3FzFcwrUc2rM3YO2bEQufTY=;
	b=gJcLerZy3yR+d/EQFfskYvyVPaY0/OCAa3L06MUufRv3Z0hKBBKeGiy+D0ie/WlRz937
	 oduxvE5uICucAkeDqBsZl8YWcQwrhZpCFh6XM3nVaUh2U9V/uPXzXObUTogB8/vrsAlUH
	 THn203pQKF+/H0oRaqREJ0Amd+zmzFkrnJFiVSrJ3zMM3parWJENEMQGBZyQmNNitRqXU
	 IzTnG1GsqIcd/bYkNqw9C57kC6SEd0pjDsvbAHZVWPFuYuYlgz38Com9uCM7VQixMh8lp
	 5QyXsiEzRg+fkVpxfJQkl2ONiV2RHEXgWAVFACI2gtmHSg3eb3YDspRvL0p/Qz2q+mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsjWohm3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F3A606A33F;
	Mon,  7 Dec 2026 20:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsjWohm3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF2771F00A04;
	Mon,  7 Dec 2026 20:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677121;
	bh=94ZR+Zem7bZSXVcA5Ebk3FzFcwrUc2rM3YO2bEQufTY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=UsjWohm3f9klxN9fbMZUxj08Y2rJrNUcW6NOjU1A1OPfD4YFhgYZgjdFmk3X9MLtR
	 AmSHry8MommHe5ccOQpMX/w/5bwNZGfQNdLWDdspG62uK/s/N4KK+ZKj23JVZOmtL5
	 Hb7G64+SEeU75F/P4ZOz4jAJKOQtIfZ3FXcxjabNsyHTh7gVNnjH5XwpfIgsXKSc3X
	 nElpTRkOiuK9ccG7vZEJmGGCRVbKqhDAh41bhjE6KpGAiA9yDSUcJNPs/ADdhj+Uqj
	 5RodvRwFEk1jmiBM1i3r1VC5UZJz02xMU82WirC/CO2Mfh1XSTFL/pwgwTMe3RrNic
	 twewLwgvY1jxg==
From: Thomas Gleixner <tglx@kernel.org>
To: Han / =?utf-8?B?7ZWc7IOB7JqwU2FuZ3dvbw==?= <sangwoo.han@nearthlab.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>, jim2101024@gmail.com,
 florian.fainelli@broadcom.com, lpieralisi@kernel.org,
 kwilczynski@kernel.org, mani@kernel.org, bhelgaas@google.com,
 bcm-kernel-feedback-list@broadcom.com, robh@kernel.org,
 linux-pci@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Inochi
 Amaoto <inochiama@gmail.com>, Radu Rendec <radu@rendec.net>, Chaoyong Zhou
 <zhouchaoyong@ruijie.com.cn>
Subject: Re: [PATCH v2] PCI/MSI: Enforce power of two allocations for MSI
In-Reply-To: <87o6awkdw7.ffs@fw13>
References: <CAFg7d9becn9_=ZzNwQ7bSBBNid28t_RnofL-Vb1cZVHVHxS9fw@mail.gmail.com>
 <20261013160612.GA1522005@bhelgaas>
 <CAFg7d9a2p2jtGyThS1M=2ZFDX0y5rpSK3H34ZuTz09R5r_ff0A@mail.gmail.com>
 <87h5i3xael.ffs@fw13> <87fqxbwla2.ffs@fw13>
 <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
 <87qzg2r6vg.ffs@fw13>
 <CAFg7d9bGPzqJ94rAaWMG+ianvWiWyrDRkQyJP9O-TAMwKKqpBw@mail.gmail.com>
 <87jylrnu2x.ffs@fw13> <87wlpljfcw.ffs@fw13> <87o6awkdw7.ffs@fw13>
Date: Mon, 07 Dec 2026 21:58:38 +0100
Message-ID: <87ld60kdtt.ffs@fw13>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Mon, Dec 07 2026 at 21:57, Thomas Gleixner wrote:
> PCI/MSI supports multiple interrupts. The hardware allows to enable up to
> the maximum supported number in power of two steps. Quite some MSI parent
> domains require power of two allocations for that as well.

Please ignore. Picked the wrong file....
