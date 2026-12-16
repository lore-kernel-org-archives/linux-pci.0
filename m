Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394690;
	b=jTgr2vN5fnt3XWe2DrlTmBh5KMBO25+FCV48jV6fp5LH/zZ/1JaUC9Tsnc2kayckShEn
	 gQbJNLYs9MhweOXnAUAxx9Iwe3EZEAAlk/sNPWDmKatiFS2wJ3SA5iKg2KvCnKZBmpi42
	 aipJKpddUBOni7TCXN+Q2AId6ZjhD9M/yWviIRDx/U7zQ+nZqn2Hl0tS+wpXV3LUd45gI
	 +/eL2rrwFTQ1CPosP4N2Nw7jqS9Y1nIFjQJES3LTociobjvrWll5m7/b31oHd7QOLB9X5
	 RQPOerPW6I0m42ozYHX35nnjGmkw0APHlncS5vN1hoV3yUvQLS89TtK9fIXLEcyX90A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394690;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g9FOGGmdHBcMSOiPsZp3tjsr38yp6oaO9dtdTWbjT0M=;
	b=bbENFcOBH9rp8Ge2hdwOINi1Y8G5/02EvnXzF190X8tf1Ks0LRpBXohF4wGdRIwNlGHa
	 8zOzB1ijBS9i+IrapT0Fz3sbCBximjXTJbYcLTmLUixULcquU/UORktXxVE4BJfLUn/SF
	 jRSA7nSpGV5N/CuBBbzhUwJbr9xYwsvUwQXnqtA/NR22yExO/Cu/fob3x3bTSQ7Iz4CF/
	 EQcnp8761G60IAjWZ1MLVTfNu98VLttbpMU+lBf1pm4jCeDoWWrNeTKAmmiyzKMmZgIbX
	 H1fD/X0PF5kb/2lVHxc73cNZNxJz38KFYzCbdKGwmAzb6PZJrzowQxAjZh207kA/x3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPjjyY6n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEF4606A321
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 04:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPjjyY6n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63A41F0156A;
	Wed, 16 Dec 2026 04:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797394689;
	bh=g9FOGGmdHBcMSOiPsZp3tjsr38yp6oaO9dtdTWbjT0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mPjjyY6nWzk0iiRN6CdAt1CVbeo3Iq+GgYvkEsiTHj+vJgeNDLH27RB0Il0KaAOUh
	 Wa+656Q1WHg4t21nS7zy9wGk5bFrjvkSa5FCmNLWGfs6no7xLWZ5ZIL7mJmfrKt4z2
	 pENtfuoMDz3bfwmGlpdLiRTEEEeESFsPQqw/UcQewgFzk4G4o4L5rzFr4Vzn9/g2tt
	 gIUlCw55ExMv642645yHBuMYvCrh5YlNuPpn/VBCZftAEJphPw4yvdib/yuuM9lMA0
	 ROmPWvoMrOrykDJHTVT5GNwS/xZxJRVEnq8tbjb9opdXH5E5ar1fzO98UcJaL3KvA+
	 sJHltjhp1UIIA==
Message-ID: <sashiko-outbox-272059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/EDR: Don't read integer value of a non-integer _DSM
 result
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216041542.1073392-2-rathodpriyank@google.com>
References: <20261216041542.1073392-2-rathodpriyank@google.com>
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
Date: Wed, 16 Dec 2026 04:18:09 +0000

> acpi_enable_dpc() logs a firmware bug when the Enable DPC _DSM does not
> return an Integer, but then still reads obj->integer.value.  For other
> object types that reads an unrelated union member and may log a second,
> misleading error.
>=20
> Check the value only if the object is an Integer.
>=20
> Fixes: ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR) support=
")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216041542.1073=
392-2-rathodpriyank@google.com?part=3D1
