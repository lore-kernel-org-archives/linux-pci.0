Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087596;
	b=jhmPWw/w3h6M02y8VHzT34KZPLbrXCMcE3X0A9S8TtNn07B6LkWxn/aN9ZPV+8/+PM2s
	 +SLJa5QI8UIClnGzNXsIqjyV74whWho0teMrMy8cZ3b55hWR5Qjx0pedeB+IKk0JxmNat
	 nAIlKNesbO9Kw8ABxtEHAjKz4Fy1tSNYKysY1c5YFPn7l8W3LVARGH4JQ1h1hNpO/eZNc
	 xnWgGcWYnl+s2uVfdYQjqdtx+kyMlzAyJWirygwtxrqLgGh0kjWWSKUzsfoXcMJF35Rry
	 IZBDHxPsG+jzEKrxL1IhUAiRr8Bv2MG9OAKBXk38bpg2iMTFXdv0lNmNnhVNN+ikiwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l5rQR+Z6ZQwwm7t12ehHKZKq1c4xCYzK8SFRCMeuDmI=;
	b=EWY85cv1LRxy5dWLkmNVYMCYaksUU78lVk2DTo+SNYi/qTXEPzOnqvFS3QOO8SsHpgmq
	 FCedNrqZNuop+4h1+4YIApFlcU1a1C4fijTxtLsWjPAfftaIHi8OP0pbLzHoSj4vX2mVd
	 2yll6od85yLw5WDD8YhStYDJUi/2RrirKaqjqF/BJmrXuLbgsYTHnAGQJzh8DYC0SS5Xg
	 iFmC0pM7bl8NduJXBHgzma0rIH/29ynz69p45PyIREQocoybdORYEFLc8sMZaQKTd/06o
	 qW27uU/FRzAolWcUKY/lZHr6H3YG8+qrmkkHfNDhNvVcKvpiopAOH1A36VkBWAOEKIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OReXMyoS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86C5606A31A;
	Tue,  1 Dec 2026 01:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OReXMyoS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C8F81F0089A;
	Tue,  1 Dec 2026 01:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796087596;
	bh=l5rQR+Z6ZQwwm7t12ehHKZKq1c4xCYzK8SFRCMeuDmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OReXMyoSM9RPjD467zR4i97+5Ir1S4AnjV/59vN3oXyEuDYIEoVQE4FF0yXPOhw8G
	 WPJy9Zjvrw5EVcYHBmPrrrmcOGd544uI1oSmVY+vWYIC7pNPKnMrzLB1bNyJDOPl/9
	 UGYyXY2iduaumWsTAerCGf5/CNuzhaOWhNbChNLIEA7T+RKkoalAUVY6gdesnfIEGP
	 4LqloJdE6b4mej+qMZjSB+R+HI9HIzR0NhMOKVkoZz7ChAJeqRAWOMEczM9/zqGM9W
	 NoUvFbpfq3zzz1kcdTMs7Ir5sStelN46KaXp99sKR08N/IC1Gk6NB3eP0GA9BkEEg8
	 ceZWww7mVtxHg==
From: SJ Park <sj@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: SJ Park <sj@kernel.org>,
	rppt@kernel.org,
	linux-pci@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	dmatlack@google.com,
	kexec@lists.infradead.org,
	pratyush@kernel.org
Subject: Re: [PATCH] MAINTAINERS: add irc channel for live update and kexec
Date: Mon, 30 Nov 2026 17:13:08 -0800
Message-ID: <20261201011309.120094-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130195743.2953832-1-pasha.tatashin@soleen.com>
References: 
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 14:57:43 -0500 Pasha Tatashin <pasha.tatashin@soleen.com> wrote:

> Add the #liveupdate irc channel (irc://irc.oftc.net/liveupdate) to the
> MAINTAINERS entries for KDUMP, KEXEC, KHO, LIVE UPDATE, and PCI LIVE
> UPDATE.
> 
> This came out of a discussion at the Live Update upstream meeting to
> help sync the Live Update roadmap.
> 
> Signed-off-by: Pasha Tatashin <pasha.tatashin@soleen.com>

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
