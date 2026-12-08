Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754497;
	b=tLUSoZ85lZhkicIuHCE4UK/4Yxa6d/XHLy4V2w3ffVsh74Uf5pb0JL4zijW886oR6/Xp
	 HknWG8V91QIgIFy2Rw37sNb6BPUwvfZ4uKPATbgei88Hrb9ah+8gUxlpPfnXQBVjn8fjM
	 eOLndUCYt3HX3Qv7UhO3mt7AFVgmxZU4H+iuounsujAoxrGdA0f6fdNd5PTmZBPlBsM6t
	 VhdusFPLofm2dcCvcwPQGwgvp+/P8ErxK1HSReTsfnWTR/g3qHmZN2VRmFhHRTlMlN2RJ
	 SIMRLuepILMBamWjq0c16Ke7BK7sUdjZXNU/5WTw7PJTGq+/aZYXh508FmnDFQFtPPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b7w4T9uM+qDPLNkzGWtl9ReYajbqExTxC/1hu20HEtQ=;
	b=Gvdo05dJ/yYlFcrb0P6pDBgizUXMiSvQ+NmQo5gc/YxiZ/iie9JdMyvivMkkKK/fDZ2S
	 O+DSCzqLrIkaUUmpGmnVzd9tjgUA6hvaUNzXLhBJrvMo9rxt60unpKpS8zLrUTd38yg2e
	 6pKq+ulxTfcqizMqAFNEWyvSHDB+TqOu8i66NFYT4yX1w1El5Mqmtp4yCmylSeTVGRtSL
	 qTpCSoSbyME6XYKZzHTy+2CEz8OFknfFavSqODX50WHSj/CkOjgzMSpghEpEav0DoiwvU
	 MzqPHma/sL1vt79Fz971DlJxsNtjxYMJ/99BDiwqZI/wfP8C10xAiaZ3wqZexqCKw6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewAFMRT7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF45606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 18:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewAFMRT7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2FDC1F00936;
	Tue,  8 Dec 2026 18:28:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754497;
	bh=b7w4T9uM+qDPLNkzGWtl9ReYajbqExTxC/1hu20HEtQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ewAFMRT7Qw469K1MexZSGMnDbNZ1BLkJ3YyAO842GmKESa0iPimi333O5NRmKPhnN
	 nAO9Q27PfmP7mjkxoiJ1snJaBVoIC7OvESNrDcynFj4h1nlVqhOfAWZh8I0eAKSjjD
	 zv4/9H/tvTHiA+8QCI7/GjMxYYtpev7I2DyFwAl6gI8HvjXweUSppvHxRQOLOA0GoJ
	 /eS1w7CrNlIWXtsL0B0q2Lj/hSpTwsqH+ehgRpvDr/agbIpLIIoMLsZuRTRHWv6OCQ
	 3Uz+cZkwHnA6SQOay1Qxu9+I2locSn6E9jBOq57MJt7J6BAA1LA7fvG+IsdYlm34bx
	 b9CO6mA9jQdYQ==
Message-ID: <sashiko-outbox-257252@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] MIPS: PCI: xtalk-bridge: use
 pci_assign_unassigned_bus_resources()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261208182024.3355014-1-sashal@kernel.org>
References: <20261208182024.3355014-1-sashal@kernel.org>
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
Date: Tue, 08 Dec 2026 18:28:16 +0000

> Commit 2a132cd3f0ca ("PCI: Remove pci_bus_assign_resources()") in the
> pci tree removes pci_bus_assign_resources(), after converting the
> callers that tree has. Commit 258a9415889d ("MIPS: PCI: xtalk-bridge:
> assign slots the PROM leaves unconfigured") added a new caller in the
> mips tree, so the driver no longer builds once the two trees are merged,
> as in linux-next:
>=20
>   arch/mips/pci/pci-xtalk-bridge.c:701:2: error: call to undeclared funct=
ion 'pci_bus_assign_resources'; ISO C99 and later do not support implicit f=
unction declarations [-Wimplicit-function-declaration]
>=20
> Call pci_assign_unassigned_bus_resources() instead, as the pci tree did
> for ftpci100 and Dino. It also sizes the windows of any bridges on that
> bus first, which does nothing when there are none.
>=20
> Fixes: 258a9415889d ("MIPS: PCI: xtalk-bridge: assign slots the PROM leav=
es unconfigured")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208182024.3355=
014-1-sashal@kernel.org?part=3D1
