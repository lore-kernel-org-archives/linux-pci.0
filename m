Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295112;
	b=wZg0EwUxNu8y8jLI2PhQ2QU6o0ehjxqdHjIHiOup9qdFn8WeLSALg8Lad1wZob8W3JWG
	 dSIkekEwhW20OIkSc6NXxon8sLiQeG77hUoTTWGAFhOmA4zQJT+UujdP5vTpMlPwERewc
	 9aYqR5vPhh70YZ5KygaW1aT2cYk0O0EXwC8TSQTHpgaPIE9ir7aKBT65nVO+wpT/0iILM
	 iZN8u336o/BArg78QemYbzCMcJ1Dp7i+xOXG389nXQiDei4o5GFi8AA68xlKFGUMULJc6
	 jgFYdPVneKCe9JqKh2M2mh9EjgWwen65Q1zzwZL5KJewaisZsOW7lmeQ6mJmcfByu3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Zl7VIyGi4TA/y+zTWvl3b7yNA+kAnrRNXCkqyfpvYok=;
	b=NpJxfbVGAeACnU0uNBWeO7XM/QTkr/EJ9NXvKC8FM50QIvnqDg8H3bvMaazvQVRvjfYz
	 yZP3MXBZEwZ9HOyMCX+e8i8qGieCsrwt5O5yUwd4GIAUxwVkbQOqm3LnEY8CWSuL42aJc
	 gbB1OP1z8MLGd66ipcdXtG2MQwtij1/lK0SpiAHtnT+V80pIBMFwnRXN09u1Stp0NSyYf
	 tbOuP7xLwsNRNmcqmrp0hzKcf4zL3dXk/CBACEd/23gMwcQtEymNiXLCJEN4wvOaRvS6O
	 ER6jOR30lyfIWfp3uV7i94LO/9Qg+Gqzp8p9QiuUf0P+vlH9u+JB08q5CLU/5mGtMbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZabAGJR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EE8606A322
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 10:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZabAGJR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292891F00893;
	Thu,  3 Dec 2026 10:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295112;
	bh=Zl7VIyGi4TA/y+zTWvl3b7yNA+kAnrRNXCkqyfpvYok=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GZabAGJRxTfqND2LnAEoitzxJY/eoY8IFeCHPEaBoiYcF+/sdaVDMJCAqtgnjlq31
	 PN0k8PcTo87GMkXWgEpzB9qp9x5nm36uLN1dSZqkI2b8Qgf5iERiZjf+kddeNmo5H0
	 AmMtom20uMyIheb76sDFUvTxVoycUxrwrpXA/r1y4kObnVhjE18JSm398DUbmgbYvz
	 oE20Gswjcisyn88kKlSrV7jJsHDL1QSLIOKIKXxsm3o0BNYbmsigfuFrXf+DYQMDoM
	 5CRsn1fry3Xbe02f0O8Cu3yX0mwREBSOOlr4mwiD9kvaZcUM696+MQUNcNhWuU1u9x
	 clsxmTuUcRnJg==
Message-ID: <sashiko-outbox-247615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: mt7621: Release port reset controls on probe
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yige Jiang" <yigejiang86@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
References: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 10:51:51 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> mt7621_pcie_parse_port() takes an exclusive reset control for each
> root port and adds the port to pcie->ports. If a later port then fails
> to parse, for instance because its PHY or reset GPIO returns
> -EPROBE_DEFER, mt7621_pcie_probe() returns without putting the reset
> controls of the ports already on the list. A failure of
> mt7621_pcie_register_host() returns without putting them as well.
>=20
> On the next probe attempt, of_reset_control_get_exclusive() for an
> earlier port finds its reset control still acquired, warns and returns
> -EBUSY. mt7621_pcie_parse_port() only treats -EPROBE_DEFER as fatal, so
> probe continues with an error pointer as that port's reset control, and
> the later assert and deassert calls warn and fail.
>=20
> Jump to remove_resets in both cases, as the mt7621_pcie_enable_ports()
> failure path already does.
>=20
> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controll=
er driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/rc-b1-20261110-vc-1=
84-61b6257957f3@gmail.com?part=3D1
