Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291710;
	b=wyQ2CUnHpTi6311ubi6r8Re/QfsVDPNm4ZS2jVqvy8UazGg2SzbfsbkTclNflvfAQ8OQ
	 vVycO/lpn2mRkHmik28KXDOPiywN1x2W0bsW2p2w6YUHmXAH49PNdjtiXsg5labI5/NTb
	 P5p8T3dIKn3K5jdpjrIAmjOiH7QZT7qNJrZNg5tpVP8XipLhEucosP4C+Q1UHFMsFOPdO
	 91GBRCXdkfMW2YODaRj3xt5E14aZ62ESKLeko2o07t8+cI6+Hfhbwi872dt3zhU1a9D2t
	 dfH609CORA8bdxGg7rRt8z3BrfnLM39d3ZOpm6i4FfALkIaeipCfibrGYrBDzYqONJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291710;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tkM3JtWLLzXiNB2UOFyHGGYDfFWLfmT6mCzC9In0Jhw=;
	b=nIKG2aDfjx+lGSIcy4jB2Y60mNd6nt80GkltTMz7KAVsoe982nI+oEfDKQLXgbj7ZYC4
	 TO1YaBcU/1H6jGOFcb++Cxap4ypiD7IBHLb3pcHej0fQVlgiHSWREfdPsgHBJPkxqAP1Y
	 DJS+4ys2ffZc3RjX8KHMZICwHQNwQrtt4srxbHUDbO8QHEsqRcdHTivHwU3/L2cb4xIKM
	 ER+ajodTCgy5cG5y2JZzMleQP2mhlo1azGLyWc2Tgduxyz6l4qICRJOuR72RSkP2gx63W
	 k4qT8GZCo22BvKlDRvRM5gHBbD5OuT9ZB6R7xcWkPvWpDDGbIVdjHDR1xw39zGk5cRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/E4FeLv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6135606A322;
	Thu,  3 Dec 2026 09:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/E4FeLv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD78A1F00893;
	Thu,  3 Dec 2026 09:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291710;
	bh=tkM3JtWLLzXiNB2UOFyHGGYDfFWLfmT6mCzC9In0Jhw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=F/E4FeLv8KlMTF3wCzN2YPhcrL4M+jUA2Zc3t+1Z6RZ/MpNe017qby7isTKinSgC1
	 ogHCEjP9RcjcMeRx+jzoHTrtFe4P4XcJ0Dm0RQnhAFTQCw2/jHh45po6j5zQ9ufBew
	 E4FwcwocpD+3beOpoCwqb/dE0NYO0ch5j9hzxTfh6CBu0oXcU2EG6Wvnm8BgQY06cl
	 QRKjIaYxCgkMjv5oXDlYdbnYYXEdNdZhkG2NfNkxLlATnVAn3+O9OneowPvKlA+LAY
	 Jtf5/RCM50/cKl4XIreqQTsXm8XkRpPVDiw5Kgjn9MqvySQk/ciwzjFP3k33v+VEmh
	 jGbFMmaa0OxLQ==
Message-ID: <840984d5-d93f-4936-8f34-e81c3efdfba3@kernel.org>
Date: Thu, 3 Dec 2026 11:55:06 +0200
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/6] PCI: rzg3s-host: Fix NVMe resume errors after s2idle
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: lpieralisi@kernel.org, kwilczynski@kernel.org, mani@kernel.org,
 robh@kernel.org, bhelgaas@google.com, p.zabel@pengutronix.de,
 claudiu.beznea@tuxon.dev, linux-pci@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org,
 Ovidiu Panait <ovidiu.panait.rb@renesas.com>,
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
References: <20261203093224.247349-1-claudiu.beznea@kernel.org>
 <20261203093224.247349-7-claudiu.beznea@kernel.org>
 <axE56diEdsHlzMbm@shikoro>
Content-Language: en-US
From: Claudiu Beznea <claudiu.beznea@kernel.org>
In-Reply-To: <axE56diEdsHlzMbm@shikoro>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/3/26 11:44, Wolfram Sang wrote:
> 
>> + * @suspended: true if the controller was suspended in suspend_noirq()
> 
> Then, maybe 'suspended_in_noirq' would be a better variable name?

Hm... I have nothing against it. Just that, I tried to keep it simple taking 
into account that this will eventually be removed by the 
https://lore.kernel.org/all/20261019065025.2146539-14-claudiu.beznea@kernel.org

Thank you,
Claudiu
