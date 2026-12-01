Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128864;
	b=VmzrH0LuvMjXAraIlMSpS/oKtdCpngf5KmOEeSknIlgW12x5EXoLZrHIXzhPoZ49xXt/
	 4mBege0kgGyD4QirrJZR3MTKGjiTxXFJG3w5tAHBaBEeyPdLK7FVqyIlfmZZoTAULzDV7
	 Cb62qm5YtSS3y6zAoAD7RqYZZi0NXTZWx/5Na4IUN3CAmydH7YyuLHCIaYV8CjK5K8ZeI
	 ssizqWekLHY68GtI+4SGnbLYO8OwDpp0zTD/ttb2EWLh1GRAWvXwjoEwegyG2QFfryKVu
	 +1wS7KLvaPwUZLuWtBwt97QkDfL67spWrEjNzfHb4VBm3RNJ5fxCZwo8gV2tMZxjp7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QsykgBTZjBCLSunF8rJR7xOv9JQBRqUTi6ktbDs1ksY=;
	b=PL9lzSgqLFwXAcz9jk3dHAz7lbIxf34MLz0mESFIGGNGStrg+gyyNDh8UniFiPkEVvNF
	 SnNgW8JuvOX8ELXiBesxRf/plyvUbYNbdLvGpAobOaZvV8eUSMJiD+axOmeJ0Bm4R/jag
	 B538flNKepC15J1QsHLM+8ybdMSDpL3dHLEYY36Wir9yTV7NHaX9LVFkkexLJ1Ixhq3a4
	 UARZJAE5TJfMbv0stkFxwbK3pxOlje/MhUSgQTWsXdCggqfODOUGddvPrUK3T1l1LS/po
	 xrkUDzv2SsZLCuyrfVG3LvGydNqVzZJEPeDSrodqlS2FGbvyNeCJtTasoj2n4lBvmyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdBSR0AQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F758606A320
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 12:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdBSR0AQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E561B1F00893;
	Tue,  1 Dec 2026 12:40:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128863;
	bh=QsykgBTZjBCLSunF8rJR7xOv9JQBRqUTi6ktbDs1ksY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EdBSR0AQsqVc+cmF8bTSePBwSYxVyQJNnBBJIgBzO/off49ASEKiEOc1ot0R9BTNs
	 xqg8Idq/q0hSFcnnloWAKfWcvJNMe50lgVpqQrEGZDUOZ4t9lAah9konZhWMzMyE/4
	 TWDSUY32LmgqrQEbSHFRDqxg31gHfTeEONc1w5i8+jcLTumhRbtmF4/0zPc2jM9Rcy
	 MjvnANVA28O6jL5xu0j2sqopoCvKQTKYTi3UxRwKBjqrZNgbbnY3kfKOQmpJ68qxQq
	 KKsOSAQS8mJEN52kZleavA+wHQLhjVE7Jx5iWCYrmgCvxyjGrzDcQMveTpzmB7xQL8
	 My2qfHBj27g0A==
Message-ID: <sashiko-outbox-243286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] PCI: Improve devres documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Philipp Stanner" <phasta@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261201122951.904104-2-phasta@kernel.org>
References: <20261201122951.904104-2-phasta@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 12:40:58 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("PCI: Deprecate public devres reversal functions"): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201122951.9041=
04-2-phasta@kernel.org
