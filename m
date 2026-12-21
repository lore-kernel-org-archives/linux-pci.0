Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876212;
	b=JMyB8/vLOlHuEJMKJhslhjjJGMUcHtM2t9SmGWciRdOUZK8dgC5sgvNtSPn7bTn9Akum
	 lJBNDM/aCwbGUje5LUbLJbANo4nX6D3YpQGT4VSmOzLl4jt3oBKfRaek8I5KQ+B5LrSlB
	 kVvt8qwysT2LTFQf7C0cUJlCANoq0eORPLZAySzNCdTBDYKWeWBnwzKogI32bfNvToAlq
	 XnEhmxYSmu9JID5Zls5ETevcVcIze6N41SRviRBOfTU+OVInQ9kabJ8NsyLhraF2RG+eu
	 L0/eaZf4yCLC28xz3ONGhXFB+HOOUC4yuamSUrg9jwIsdWyoW2OgRQCPJ2e5Z5JAjdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876212;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=39ORcI+K8dFK/gOVGT3MYacZRFCxfG67T/4SmfhAjWs=;
	b=IMr4NpDDU6dKyqowKGD4gpdO9agHBpaGBz0xZuKAK0FkA4aMyesNppvkjFbPFDWS9USw
	 ENNs+O/VLT0N82hCfsbfP9YTBB/5PlnuUkhv8jE59qDc/215zrS32Y/ekBwTk9fkNKyu/
	 RTd2KXqCTHACuAamxMCtefQ5ssxO6qi98uGHJXiY+1N8yYYLBTiySLbkY684OV9ZyR8js
	 Fa4k5/LeHI9p3eDGRKQ/tqY7d1zNJwNxp+qLJNxv8dXjKUjG49mR2KlZMvgXSgbHH9mRk
	 SR0SRZi8i615ravlMg5FdzGqvFCEDDQFwrd9pa2KkMBteWj778fMqQobLcJyy54crHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmSEMYf8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864AE606A33D
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 18:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmSEMYf8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04B691F000D9;
	Mon, 21 Dec 2026 18:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797876212;
	bh=39ORcI+K8dFK/gOVGT3MYacZRFCxfG67T/4SmfhAjWs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CmSEMYf8P5cWyQJl/4zc6siXeSZu34DldOAkymep1paLyuTxSy31HwtGT2h7wgXK2
	 +YcIYQclgFOWOCbRTGnzzprd3DtnCPZfU+oyj/8J7SGUztdpF8lj1e7yHMbKDZ6rWR
	 4jbMwmQb+wuczBkY5//lhUKOy3ku/9J4ODnAoUmmh1ki8gcUcK8Pp85Al73tPCW00w
	 KDxalVNlm/YfRUyxgmOfdPiEdC1r+yDpD5EY58xUYuG8ZnptsW+NYDIVJukOoZxRFh
	 GUndJ0qAnnGfuGM6iWAPdVa5xIS9gslbtojX+t6seQXBJKGZ7ENea5ZiF4UbyE4Gx7
	 uidmNa1aZh+XA==
Message-ID: <sashiko-outbox-282251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] PCI: Add device-specific reset for
 Qualcomm SDX62/SDX65 modems
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221171316.1184659-212-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-212-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:03:31 +0000

> From: Jose Ignacio Tornos Martinez <jtornosm@redhat.com>
>=20
> [ Upstream commit 39e0f013dbe2a3267fda037cd84f8ae344282803 ]
>=20
> Qualcomm SDX62/SDX65 5G modems (17cb:0308) lack working reset methods for
> VFIO passthrough scenarios. These devices have no FLR capability, adverti=
se
> NoSoftRst+ (blocking PM reset), and have broken bus reset.
>=20
> Standard reset methods were already disabled for these devices by commit
> 6a4f64c3a3ad ("PCI: Avoid SBR for Qualcomm WCN6855/WCN7850 WiFi,
> SDX62/SDX65 modems") because they were not working (quirk_no_bus_reset).
>=20
> VFIO attempts to reset devices on every reassignment. Without a proper
> reset capability, these devices never successfully initialize even on fir=
st
> VM assignment.
> [ ... ]
> Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
> Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
> Acked-by: Alex Williamson <alex@shazbot.org>
> Link: https://patch.msgid.link/20261005105436.83962-2-jtornosm@redhat.com
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-212-sashal@kernel.org?part=3D1
