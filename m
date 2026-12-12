Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072693;
	b=JBYnCW15mfFVeFr0hDdZIQj9NFiFZ5Po+C4HC6QnoOqeP+84UyhWljq7JoWIeB19sKl2
	 3f317NdJ+WfWZenbvERCOzWd9H0nEGiVnUnQhHH8XAP2536hIcjjVvYqdESn+KRPwHSDR
	 E+vdVxZua7cuZwCd5THsg7F+oiXYIHZchUAfQaMg3FTmMYvF8V6ponoa65+4gUC4w4ArT
	 DpglzQGPrG/E4L1GFcy6INHTfV4fH6kjqHQIhdO1ESEYm1t8d6VMu2LdXIOshcfNYMJ8p
	 awOI92lnkV95PBUFCSIy3k6QGGBKxwKtrjB/gMRcOn5SQBuyIMmXcl7sBNaoXfu/0Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6oJJSFspL2NIrHHN00bjZYzl6d9tq8mbI6I4nmSlNPc=;
	b=D2Lt1UXpASB+cHZ/EytaLYuhTFEnGKTkjWk8DpITcLdBPEfI5yjJVHiOQMre8IGcPLp4
	 lxRyKtbIiU8pv6MfamgBHrrq5N3S9vh41s5KmGT3YbV6ozC4m2mw36szW7GiC4ZhBs99U
	 Kj+4l9w/BUHFY6Zh435PoCG1uEAwlFBkGxz7SZRj7UR5MAz3lreudvctSvWDRanWC3LmP
	 XexswXmr2UUw5EY8VhgNl2aNCT5J9W25DeEgP8BIJm508Slu6BwDXeRDx7xWMRjXFkZ18
	 bIX30IazrDyWMwF4ovK5knTKqvtciEV6HQ0eSaLtJHFgudsnbJ12XwVikfrtYRwBApg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyK3Fo7t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AEE606A31A
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 10:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyK3Fo7t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31ED11F00936;
	Sat, 12 Dec 2026 10:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072693;
	bh=6oJJSFspL2NIrHHN00bjZYzl6d9tq8mbI6I4nmSlNPc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jyK3Fo7tlNcNwefhlO/OECOTOFgC+8DiW0V3jk12qHrC12Bhr5KtCLgdqKTDp203L
	 fzc+DMGIBVo6pvS8l3NNKFVGL4L66TlpqRqc3krrKhRzDVEr1vV3vMZ/xg3el8UZsO
	 k4YrO77DOxq/9oiXD5qFn2m14SKssYkoItXGYQ2opjrIKeuXVXjPxQwrMuqqp0K6MK
	 i5nnEf4uQOhUWnYC3113Dzys+PQUydc284zMMbE3BL+v9C4cVCXknSV+8wRAJanneH
	 yNLsQT4hmVSqiVQ1/x1KJETejWYEenwO/21yjOr9zK6fOr/HIoic19AL2TMkI4d/9x
	 Geqo9KH58ajlg==
Message-ID: <sashiko-outbox-265436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: layerscape-ep: Use threaded IRQ for PME event
 handler
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Zhang" <18255117159@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261212104130.2574701-1-18255117159@163.com>
References: <20261212104130.2574701-1-18255117159@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 10:51:32 +0000

> ls_pcie_ep_event_handler() is registered with devm_request_irq() as a
> hard IRQ handler and calls dw_pcie_ep_linkup()/dw_pcie_ep_linkdown() on
> Link Up/Down events. Those call pci_epc_linkup()/pci_epc_linkdown(), which
> take the epc->list_lock mutex, so they must not run in atomic context.
>=20
> Register the handler with devm_request_threaded_irq() so it runs in
> process context.
>=20
> Fixes: 061cbfab09fb35 ("PCI: layerscape: Add the endpoint linkup notifier=
 support")
> Co-developed-by: Liwen Gan <1006811761@qq.com>
> Signed-off-by: Liwen Gan <1006811761@qq.com>
> Signed-off-by: Hans Zhang <18255117159@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212104130.2574=
701-1-18255117159@163.com?part=3D1
