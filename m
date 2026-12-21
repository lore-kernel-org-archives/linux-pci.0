Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797831003;
	b=u9UY+t4PJB5+txqM14G73whxiE8tlrXypeGnoceQwEhf6bzUZODXEIpjleB8ftm8gZuS
	 bxVSZeCNl7ii1lTg+YiJn3sZchhIFvEfC7x5PFBJizbIzD7iE0klebXe1GSN7cY/GN5OS
	 bv/F3kW3Qw+I/VhMj0YpNMXCNFC+rTEvkutWjhcK13zXauj5G5wMpNjYpvHc0Wqav4ZJT
	 6ux6QvI8bWn8b/YiSzdNiWvHjfS6Bk8EH6P2m/mhqF/Si8X4jqsspDVwibvp4ikLaP+Or
	 mVViUfga0AkusIGdsYkGKI1c25FSTfcnUx34K8SeZjg830fZC6If1e+emMvZThW+t3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831003;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=T/ltkHiCiKtOFg/zcoAI/C2TBQWT+NMG4FXMgFkPc68=;
	b=gweAPC2WIHwfWVUaJqiuD1sv7LdLiE5Qk1764t49STnu37IhGg+VsoEFZ+cfDE8qW/cf
	 5nAyLpbU/VM60CkYXrajPja5+NbHkus0LrnEWdBD9r5gmKtAhYZjgd0uswzyj6JzE51+J
	 6l6bbolxq0PwbME2UPMP7F5Esr5r4nZlj4cfm1GEY6AVv9J/TF55j64umiRtqi+xqBfxT
	 /squuaOFL1+34Z31pTm4YLBPSdm+d2OvzuoI29ndpZGEXEESC6Wk95jURi2pbfSM4GkOB
	 P1tW7aK/jWZKfpKdN56lbPep357jlBr0/88Wiqs6A4NuaFfiYYzZlLaABnk1viXj1cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=RtUNzdze;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.11
Received: from sender-op-o11.zoho.eu (sender-op-o11.zoho.eu [136.143.169.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05B9606A334;
	Mon, 21 Dec 2026 05:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05B9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=RtUNzdze
ARC-Seal: i=1; a=rsa-sha256; t=1797830974; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=YuJYJjg//KMvh48HDb8evseGxv7q5/bhGzvP3GLw7FeoxFfs07+8dRKJlWhjXXYNblbepTatkeYGmDAIY6lxNd3dS3jAq56KrPIxri5ye3OF3eqS7YtLHr7EDM9DLPrabY5R1fB+WFodMEAuRYtTnNX3k+YTo65XsClqTFqSSm0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797830974; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=T/ltkHiCiKtOFg/zcoAI/C2TBQWT+NMG4FXMgFkPc68=; 
	b=PgtfbnWFhNtE6T+LPCMHN1+SOLSLsYMf3Nk2MrbMNpUWirjHRhjBvw9xalLfGkil4F8LyNb/JaXZrgEGSz38kkguHHgCezfo8mD2teRsyTERQXnbJsR1T+dqXM2UbAxQFRP5eQL3p3iTp0JG6Ndlu2td1to4cHRcS2Sedc0/Hxs=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=RtUNzdzevkCOkw8XIe4bPTnEWoYlH4no5Kxap38fzvONGXSzOZ92rrUcY4z28LYh10Dzc6U531pk3RpIojXmxCEABeYi4/wGwzY5laurlXAU/iAPmjr7cj5LQCph4i0HbZYpnDGUd9vLt6VWW9jZOhJPb0Rk8q5DWHdKlA+akJI=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=T/ltkHiCiKtOFg/zcoAI/C2TBQWT+NMG4FXMgFkPc68=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797830972818341.0768431786789;
	Mon, 21 Dec 2026 06:29:32 +0100 (CET)
Date: Mon, 21 Dec 2026 07:29:30 +0200
From: Igor Velkov <iav@iav.lv>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Lucas Tanure <tanure@linux.com>, stable@vger.kernel.org
Subject: Re: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s exit latency
Message-ID: <20261221-072422-re-30f4aad6@iav.lv>
In-Reply-To: <c040920d-d656-419e-a137-0eea306057bd@oss.qualcomm.com>
References: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv> <c040920d-d656-419e-a137-0eea306057bd@oss.qualcomm.com>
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

On Mon, Dec 21, 2026 at 09:15 +0530, Krishna Chaitanya Chundru wrote:
> > Set 255, the maximum, as pcie-dw-rockchip does.
> I would suggest to use devicetree[1] to pass this information for the platform
> you are using seeing the issue instead of hard cording in the driver.

A devicetree property suits a value that differs between boards. This
one does not need to: the only cost of 255 is a longer L0s exit, the
patch reports it, and the ASPM core keeps L0s off where it is too long.
Do you know of a board that needs a different N_FTS?
