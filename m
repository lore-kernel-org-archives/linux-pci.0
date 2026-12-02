Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796179327;
	b=zoffK6Bl7LvlTk2NM+qMX9ShsUs6ruMIYDWqwluZP8RA+9cUw0QseGBkn8uKMq9Kixjb
	 KNlhKZeN0Yg+EBgQBZNrLRZZ5/1ghPeeGKvXPekELgRVJtjDYLEIlZ3NBJtVficZEOk8X
	 RLPfdBva0MNu5z7rvsMRPWi/entUi2f416iw/9xdSE0Tx2GG1OaBmXaAQIMBHe5ZlZz1L
	 s9Ai0XqTWRj/bExSRoBnAS/t9BPnWnjaxouMlqDZsx9zfO85ueJA6PzkIbG2LZ2lIMGt7
	 PN8dwitWSoTWv6vVd/P2oE7V11fx+JnVJLA9wkUy47mER1o7xUdcXEJG0WQbM6PxZHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179327;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5+4jmSXkzMt0Hbvz6cNfAEAO3tyvtUrby5FcGqxcsNw=;
	b=Z73iaiTMm8UuFIvQEc3bhqDjIbSat03ksENPewO0b3/ib8jrexYjhPioW6X5FgtAnf7W
	 Iv5P3MInHTRY74Y6HFkJx92Jbge7dSVJhvgag3IRzEnIeIGQK7Cz2F/6M4MxmIEv5lVlS
	 YjlIA+O2Da2+TY1iz/M0artSOLpkuT9ALsej4HD7kF52YQlVXNMUomTzP1PRU9cNAEx9o
	 P0cgqNyNdd/bJ+2CkQxUZq8XyYPwbdfNDBfcGype5nHGNPZc8GM++VvRDtbukx/CuFqs3
	 mp4rxVpTzFoW42mMYl4g1NGq5kaRWtiBLDKOy4+tTp24ZH6H4VuXMHfBilOPCc+RAYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=Fgj4cwlf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECE4606A31A;
	Wed,  2 Dec 2026 02:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ECE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=Fgj4cwlf
ARC-Seal: i=1; a=rsa-sha256; t=1796179279; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=BXbhA03bnoDsqvisBZ02MR3p+Zf+EhjMG7WxV4RtKBbnBCg+YhKLqUwEKPC4kyv0xTbLBvSMfNOVrEMdy0c61PmDEh3Okhlh0MgSnhBhqJ4EWFVlkqnmeA5El4LbuokNOPFAFcgI1hFNpA4vLaDlIbIYqcInSbrHesYKQeLiRlI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796179279; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=5+4jmSXkzMt0Hbvz6cNfAEAO3tyvtUrby5FcGqxcsNw=; 
	b=CmimQ2i9uGow3N3UZzSTY66L9tWmNWeoBKJH0gJ7pOtbAjY1YP2AH0rHuNozWt3gThPtNWCb9fZn6eHlqcn7m+67pPSA6huDX+NG00J3gAq1n9IampX1O7+dq/CtkbfCxnIwwuI5gsAvqXQCpGCIQyjOX9MM8zQmXk9qS6GTO4Y=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=Fgj4cwlftV9rguQBX6AoN0LnnIm/pW6h2zH+0X37ypbtEu4XYswS08piv35jnE7terJifNwKQrOJnrE80Kyfa5lER2I2rwy/wl95gh6Iambsd6FJfHUNgJKGYCiDykwIe17OKUMtHBBrS29sygG0VJOBrbZJLQq8YRmVsyAmYjk=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=5+4jmSXkzMt0Hbvz6cNfAEAO3tyvtUrby5FcGqxcsNw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796179275929630.7409164126041;
	Wed, 2 Dec 2026 03:41:15 +0100 (CET)
Date: Wed, 02 Dec 2026 04:41:14 +0200
From: Igor Velkov <iav@iav.lv>
To: Anand Moon <linux.amoon@gmail.com>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Manivannan Sadhasivam <mani@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, iav@iav.lv
Subject: Re: [PATCH] PCI: rockchip-host: Support hibernation with endpoints in D0
Message-ID: <20261202-re-anand-rockchip-rails-test@iav.lv>
In-Reply-To: <CANAwSgQ71TH6Y5oxsT4ztbFsZeUZ9Rt3PKSHNjcttwWdEnmCTw@mail.gmail.com>
References: <20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv> <CANAwSgRaHubdh8o5Zd3k5Sa_jf5fWuEuCXqbQu7gGL71MwC+8g@mail.gmail.com> <20261119-re-anand-rockchip-hib-rails@iav.lv> <CANAwSgSs75e6ACaP-bw_JGJ1=VrMGmvduDCx6HMhXSmLsOJddg@mail.gmail.com> <CANAwSgQ71TH6Y5oxsT4ztbFsZeUZ9Rt3PKSHNjcttwWdEnmCTw@mail.gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 1 Dec 2026, Anand Moon wrote:
> Could you give this patch a try? My RK3399 dev board is currently broken,
> so I can't test it myself.

Hi Anand,

Tested on v7.4-rc3 (your base), with ep_gpio renamed to perst_gpio.

Helios64, where vpcie3v3 is switchable: s2idle fails 2 of 2 with the
diff ("PCIe link training gen1 timeout!", resume_noirq returns -110),
8 of 9 without it. The JMB585 gets power back while PERST# is still
asserted and the link does not train. The one failure without the diff
is a config read abort after resume, which plain rc3 also shows.

ROCK Pi 4A: vcc3v3_pcie and vcc_0v9 are regulator-always-on, so the
diff does not cut them; 10 of 11 with it, 11 of 12 without.

The enable counts look balanced already: suspend and resume toggle
only vpcie0v9. Which failure does the change fix?

--
Igor Velkov <iav@iav.lv>
