Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574140;
	b=PdxNKwoq8lIiCOE5AS3rLjVxM/bvD+VrqbhLskWe0HSUvpa768nAvV0Lb0KnQ/joyAq6
	 4s1pl38JYb6YaXIAF3ZWPqz2lm2f6QOh/Wqm4Ytqo+X2YD9h7sdec3r1BJ6IEkGpq8iZ8
	 jMGRFySIuBOeNaT5ZY7yEKmWR6Gv/4tybGuzMqez/c4njEAfT/vA1jaX5QHjqW9MY+1IX
	 RQaf7/n0wxOwcZ+ZCKmJIZ+Ppgvc35WZ2JvNN/yf8uWbihY/GFwPm17R/paONH9hal5s2
	 Rr8Mm2+CBc8Jj0Axl1B0YwoAAqLNPAPJBomNZLdRfrtCcncRMXAme68t4/xDauLxggA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574140;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HfBsgP+oAWqZONe7msR1jnKXIL70jKVaOulJz6JExb4=;
	b=0GgYgXgjDQ1Dov1zyc/KvLKqV0kU7aYQdkqulJZ3dWDkSiG9F1yUfTTtoTRYIhAHADLe
	 hnJLYJvohRjNRQegUCXhaCdHdCubwJcuHULFk0AMVth/fOo971n/fN4UPjiYqTPPZTk04
	 9YmK+Mxc523FNNoShbuZWSW0bV4fH56c0UBar+Z/x4gbfbMQzkS9A/zGox0Vn0Vz7hDxl
	 tYs+Tf4I3zHI0IIRs3aB7lIrrgK2D6cMiCL0AxvbEraGDHO9ikjvllC5PMfZkgegm+uW+
	 jXA33PPB8BmLX6lXCQYv6l2STzJ8ZhE5TuRGmTq7CKOVDtapwqSgY3hVy/6Yv7afaUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogiasVjE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E25606A31F;
	Sun,  6 Dec 2026 16:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogiasVjE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17ED71F0092B;
	Sun,  6 Dec 2026 16:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796574140;
	bh=HfBsgP+oAWqZONe7msR1jnKXIL70jKVaOulJz6JExb4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ogiasVjE25/5vDaRsGoUMU6XbQXZq/F3G+nyqxOhwzhjH/2to+ChwkLLh5JXUhbZE
	 S/EkQjr/QrRD9VdPULSHT0BTTg15z7Ejw0ZgXZGiNQ/LZf+lQUd8wei7LzbdRUTuw9
	 zEjrRpiRwZdxMz3/3GD3v9k0NX2wWk0Q5OtCzL4h2ZNqOYyG5dBzs/ePtQ3Zdj955G
	 tH9dNsGMX2MsAa+RLMmgl/NPyFt9+IDTiFrEb5hhDEMgFqsYd3uOWMX9dJMQbhIq/L
	 AGphnODc6uJT9VuVnx+7F9SgLlE5+msQSFsVvwtNfXYvNXnpt40tHZyCNNRPogGZsm
	 2pEEP0Md0vj5Q==
Date: Sun, 6 Dec 2026 17:22:16 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Koichiro Den <den@valinux.co.jp>
Cc: Marek Vasut <marek.vasut@mailbox.org>, Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH] PCI: rcar-gen4: Set SRIS mode in
 rcar_gen4_pcie_common_init()
Message-ID: <axWLuOpgjLf9doYu@ryzen>
References: <20261129154135.277882-1-marek.vasut+renesas@mailbox.org>
 <aw0wuZd7GEyuH6R1@z790sl>
 <acc0d399-cb0f-4dc0-833f-ec64315266aa@mailbox.org>
 <aw_hWjIxZp3WoNhw@z790sl>
 <axGea-ozOExpmTNX@ryzen>
 <axIRrVqGQm2I_23s@z790sl>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axIRrVqGQm2I_23s@z790sl>

Hello Koichiro,

On Fri, Dec 04, 2026 at 11:26:03AM +0900, Koichiro Den wrote:
> For S4, Figure 104.5 in S4 UM puts SRNS and SRIS in the same "Separate REFCLK"
> branch. So I'd expect the S4 driver to use the same controller settings for
> "srns" and "sris" at that step. That's where it seems to me to differ from
> RK3588.
> (Marek, I'm sure you know much better than I do. If I've missed a knob in the
> controller or its PHY for selecting between SRIS and SRNS, please let me know.)

If we look at the patch in $subject:
https://lore.kernel.org/linux-pci/20261129154135.277882-1-marek.vasut+renesas@mailbox.org/

@@ -265,6 +266,9 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
 	if (dw->num_lanes < 4)
 		val |= BIFUR_MOD_SET_ON;
 
+	if (rcar->drvdata->sris_mode)
+		val |= APP_SRIS_MODE;
+


This would come from device tree rather than from static struct
rcar_gen4_pcie_drvdata.

Setting this bit obviously enables SRIS mode, not setting this bit would
be SRNS mode.

(I assume that S4 has another bit that controls "Separate REFCLK", which
is independent from the APP_SRIS_MODE bit.)


Kind regards,
Niklas
