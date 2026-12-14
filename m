Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217206;
	b=GiYtg37fX2KXkB4OzhKqWcBl442pbn10EzyAn/ltUQq4OBW/pesp9YCraOmnAiubhtci
	 fRDRUa0Vn1/j5WpHw4GnhPKTA3ztWmVM7e99TUgQ2wsAiqqmwNJn7o5B0OeVhYTyhWWwH
	 S4SMGoq0Wu9N29XgiQrq8VFki+/1/ORgE6QtnJJx04J3nqn5qx6ip540nGElRviFKILbd
	 WeObm8SuJg3IezAITiYHEZLO+gCsUhS3khzqwboBLMUHSk0qLzY55UFtL2ypra573sI0f
	 0X4Gkt5ukeFvVs8fsoZxhoMGuVJ96eQaQLJDs2+BdmgheZLJb93774ppJFNMw9y0rcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bimpMOVI/mINx29iipB1L9u57MXymbga844evTsE7UA=;
	b=H2i2ZgCvq75xWmQJQrW9MRQqvqgMGqaVZxkSFZIYIsjWv1Gay5TB1AaRtpI9bth2eOYa
	 73xV6XjA4AcJyfOad1kg7s14e95mu4so4IXp452F0HQ2muZnxiwrLZR5GYTgpN9VmnJIG
	 zBBuRqcQSBLx1L4W3P++Pvqu0m3H3kYB2O+pAD5MB8jQtj1RjUpZqFyAyawvRljg5DS9C
	 5JxbsH2F5V21MZt2nG6X5GAVtdFHK39Oweqc7hX6kyccJy1/lY/JrQ4GlGb68zfOmBbAE
	 owCPo9ZHbnEh4kXQIVJiwx4XaNfRye0lJK5OY1gDxw+QeDEjzE6p27tMj4VZlCN0kRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fyq5ZDPc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56317606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 03:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fyq5ZDPc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DF511F01563;
	Mon, 14 Dec 2026 03:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217206;
	bh=bimpMOVI/mINx29iipB1L9u57MXymbga844evTsE7UA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fyq5ZDPcJOt/ACBhzKy5WJ7ZXyUugg//E+TBpiXdz31dpPrg6bTGzK6npFJ4LLLa+
	 A6Xuj6myqlfOVOSUEZ5GBi+9gnNTn9Y87agJzklFD7GawXltBrirkCBGqhcFvqc1yl
	 P6fQ77rXmCZFNI4HVxSs0sLM1X3ysHWpnf/ywPvsnz8lcSuBEOA5j7xWDjEO7K6Sdy
	 3fqQTde1GmWJigBnxEyFFnbH3n5QTuwyj0q3+xCIHDqKiprUrXFDxWqhNzH6y32g1C
	 oLyUUqiPDbaveo50pW9jYx/6SGu5l7BfYZS2c2jK+cGp5cjcSmqx802hEUyZZKCcKk
	 9QJp27+iOqkvQ==
Message-ID: <sashiko-outbox-267716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: dwc: Fix uninitialized pre_pos in
 dw_pcie_remove_ext_capability()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ja Mozart" <zhangtao.ma@rock-chips.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>
References: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>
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
Date: Mon, 14 Dec 2026 03:00:05 +0000

> PCI_FIND_NEXT_EXT_CAP() stores the preceding capability position through a
> u16 pointer:
>=20
> 	*(u16 *)prev_ptr =3D __prev_pos;
>=20
> but dw_pcie_remove_ext_capability() declares pre_pos as int.  Only the low
> 16 bits get initialized, the upper 16 bits keep whatever was on the stack,
> and that garbage is later used as a DBI register offset:
>=20
> 	pre_header =3D dw_pcie_readl_dbi(pci, pre_pos);
>=20
> which can read from an unmapped address and crash:
>=20
>   Unable to handle kernel paging request at virtual address ffff80009bd10=
148
>   ...
>   dw_pcie_read
>   dw_pcie_remove_ext_capability
>   rockchip_pcie_ep_init
>   dw_pcie_ep_init_registers
>=20
> Declare pre_pos (and cap_pos) as u16 so the whole variable is initialized
> by the macro, as already done in dw_pcie_remove_capability() for the
> standard capability path.
>=20
> Fixes: 0183562f1e82 ("PCI: dwc: Add new APIs to remove standard and exten=
ded Capability")
> Signed-off-by: Ja Mozart <zhangtao.ma@rock-chips.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214025212.1113=
825-1-zhangtao.ma@rock-chips.com?part=3D1
