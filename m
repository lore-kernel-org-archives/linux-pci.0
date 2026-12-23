Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028730;
	b=tUoPVyz4FYfAL+aNJ2zJFJqlAnex/vwZ0SybA7kYsye7R8mKmVzlLyI0UaMbjwWP4NFS
	 ZLyOnZ09YJ8Q5hOl0TFuL1Hx4G96jI74/NtDRFhtZnsndzGLzIXnmIykz+EnvsPrnitZc
	 +pei/6ijsNhwRLvayMrS/Yz8hT83WuZPHljclN3xgKbxT2BV01fYZuLmcHRf2JFUNAnTz
	 xrNXMnaS2ofxvDmB9OgKo2xOl+72JrUF90kKbPppVEc4zQnKjRta4KnaG+BivgNqeDLM9
	 OAZfKHg7Wd43UUMuztm+zPJltPnIb/hnG4tZD+9arXxVxGNf/93EHkvK/pOXOMna5SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028730;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dHuWECfNny5k3fTH1ws+8XA3YoTe2CsQ9OveRbEohok=;
	b=TweZOV1148rG8Xw0tNkbtzbidxxKaGegIWpn+M9rs9B+uvv0of9rfx5JszsC6ZPxhST2
	 kYRGeu3gX83rFZTWo3550qCzmk/uY9NBLOKxJhTSJ5yfTu7nLQGWDkA8FX7uYpQfMP+GX
	 IgNjEgWLxMyMOk2ibbDCzcN2omDsp6la4Y07YkhQHtLsvkcMmC5yFMr9828AqyyCr3f7u
	 ryQ3BctKnDbVuoRSDOP3efQ6zNvetEcd2iF4fd6YkzNEHVTNqm3hXXBtRieinyxZ1wVmg
	 p2kjjsSP9eLSQ0ro6BU7Tjkjdc97teBHj0jf6VvCCP44rEVQrpecZrgfL9DSvbPdWnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJ7ErXXV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94F9606A31A
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 12:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJ7ErXXV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60E691F000DA;
	Wed, 23 Dec 2026 12:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028730;
	bh=dHuWECfNny5k3fTH1ws+8XA3YoTe2CsQ9OveRbEohok=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nJ7ErXXVuHNPCTp8g6XB4ZOP189Sub3JkNcUSuZG82zzhli+eJJUxT4MRYqgjUJ7h
	 7vjTlu922tqvvbsqosJx7QCOL0YveBe2CWEI6h6/+AOAWS7aaN4laiFnPfdlnn/MpH
	 P9qGqkvgf5mKWsDzIX/ambEyBsoquxYz1FWg45OBKnK1AtYPTEO1DRYjxJPJtLjAYx
	 0sfbrhfZZeiWEd1IcO0c6/6Y7M+1LZMxLQynbeM/mQRYS+dNAfPytlMuJwiPz28Syn
	 e1ozpie9Xa0idzqBjQ8CwR4GOMymoCkvq1bWq8Py5x/EePDhVT+KeUAWrOhn7jYvtb
	 fbQkpZEfgmMsw==
Message-ID: <sashiko-outbox-286080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] PCI: Fix endpoint lifecycle, scratchpad bounds,
 TPH, and layerscape bugs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261223121058.1406652-1-lee@kernel.org>
References: <20261223121058.1406652-1-lee@kernel.org>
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
Date: Wed, 23 Dec 2026 12:25:29 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223121058.1406=
652-1-lee@kernel.org
