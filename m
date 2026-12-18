Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627960;
	b=QEPHacHB06+7X28lRjM4lwsGTRX9CRtI/I/KtwaxVjpHUwKQdmXo1KVO3bpa+OqJ3S6I
	 1uTJPwIXztd1Yz88x9Mkv7eQ+ORoQewCYPPj3BVXyVB1KyDOFHnR9U8KWuK1AbNT8eKyU
	 ATbWh6uB3uPHOBPN/Ggf/B41gFhs2PyCV1Y1emM03UI1Jjrf96rpV6vDt0lyICZ8Si56s
	 23eQlJBxnPIfFiRuggHNIbgozWGLGVDER2hBXHVMFPGxoPdEOW7pd1iPr9VSDp4Fw48uz
	 wRFEQBe4oxwTJMD51lqqNKI8zzJKxCK0+uQxDgli4rqR6SFBkJZJkjChYN0L2APJKEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/7EwNqEuTpJP7dDrWU5u4tSVRqGv1OqapoqY5pIibaM=;
	b=UI955PrfhCSjlLMh6K/qBNRSqLdIOYzCEf51mSzH4QpGAdlFzlmgwXDx6NOxq78leDIS
	 WdeDw3R3+QcqylCjJHHo5o+6n8D9aq7ty1yolFn1redsfH3CUyuu8qSDxopeY+WEUJzkM
	 7X4+9nxVxzJjo9KXH2JXPs5M9mm4pDPZLWWL3CLhNffjlPkJTS1Bv5vU0U1COlQQHpYpf
	 6yRF9KdJlzqnu+doHUWEFfFiKnQ2PSNFs8t86ZnIige8a4KhMCGXQzzaGn3CxDnC8orzi
	 bh/3GM1OBZ5kiCei/JXiWQOOcxdv8slPfQizBCYYdVHSJ2ph/6CPp0atytc3cMTWl1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1jzmqkH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96952606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 21:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1jzmqkH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E96F1F000DA;
	Fri, 18 Dec 2026 21:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627960;
	bh=/7EwNqEuTpJP7dDrWU5u4tSVRqGv1OqapoqY5pIibaM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=E1jzmqkHv5Ll7/y5PpHK6skqC9H6RJJZkftAFzAJeyWHJhHFYgi+dz8g3WRfsNTn4
	 EtZQWusIaIi5JNi3MtwD8zivzKU/FwSIqE2o7hxnjHeG1chz0awQyjywHSnLotRSim
	 AUkW5XVdcpvU4yiZ8VKFaJQCu87mv1edVKGPykx7gfD2WbOuXbCG6JpmHgcsT+yZrx
	 jBrEnTMY3ZDEYcQwmduLMcHbVTjpcF/G5BEGCsNICaXlC6TeFEbhB7YldshOLVDpRv
	 miePvEC2Fr29byKR4ZUoHoaQ6fGYNUQa9npOmzEY0kp7/orLFdoG6Sj2OaJkg1F+vv
	 gTWN9ABVq6/wA==
Message-ID: <sashiko-outbox-278674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] PCI/AER: Expose AER configuration registers
 through sysfs and add KUnit tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261218204840.2828292-1-rathodpriyank@google.com>
References: <20261218204840.2828292-1-rathodpriyank@google.com>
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
Date: Fri, 18 Dec 2026 21:05:59 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("PCI/AER: Expose AER configuration registers through..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218204840.2828=
292-1-rathodpriyank@google.com
