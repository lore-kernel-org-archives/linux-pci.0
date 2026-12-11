Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987099;
	b=FtHqOiH/UMnUEF7/QmknSziDD8rg0u1o9Scjdhl0exnXCiNxrYYZErqOjytMiBA4mGKw
	 osY2tnlI2+SZmjJ0wU0Nw/9NnT7osSjhDEOfnIgf9j4RUjKGbw0kSbzmVSLcsnWLa0YPo
	 qHN2wWNKnuwzhG+ZtFNSgi3DBY2sxfUqYT/Rp21duiq6cAdbpxZi3E4XJMiPKWuzhFHU7
	 JPrUm3sngH2Oj4kdn3XeKgSHC7/CR1bxTG5xsQbIY9/3EtJ0NI0Wd7qb4OmNMjkxwld5p
	 Qf1NI63PLBdqUtRkoO1RLtmUQaaHiJReRY2hQH43fW41fgXa7Q8sD7sK6YeK1rPxRwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bo1UN3XwJ2QL6oxndsNM3CZsMEL5Y5qapuUjMqofBY4=;
	b=eNPQFenOyOI45ilOaoQsryWjw8h2xPxOAQBLu/GDD3mpes1j5tNgGd8CbQrtS6+x4MEW
	 sXv40cRjwv8gY3r6XUJ8rxQIkDwh/m28PJmpg2siytRP28ZAC137kJq3UXd3XSn14eZI9
	 uMVtrlO2d7eeAL9R96WbAzGBO+oPzQuLQpS9GWKDFJO9IGlSJb/iXrvNQP5VHQUOQMIst
	 u06QXpaVAgH87+S6F2QH3uAB6o32NICun9vxlQLb06EGhODnbUG8HfEte6W3/1438Ef3M
	 7UvxsphhUniuX0dzXFxN7qvYwZHMvIfzUpkOe/leJ/BRWywkXjU7Ze3Q68hL0WHtCXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdM6TK65;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78E4606A329
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 11:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdM6TK65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DDE71F0093B;
	Fri, 11 Dec 2026 11:04:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987099;
	bh=bo1UN3XwJ2QL6oxndsNM3CZsMEL5Y5qapuUjMqofBY4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YdM6TK65W+EBVeujzOWolXUcMo9KOQpoF428ygoo+5k8q1yWxOaWyaX2kogsmm4WA
	 3trv11D+mNUOtSEYkabfra4uoFyyHK1UwElmPHCwQrbTMFtvCfZnm1q1xlwufo6k01
	 aMcO/oQrXr7+3UxUGMOKieYkLx5ibaRYgMasMvn7AbxqFlIPICQQzEMEh8mrjKn1A5
	 58+VMK1PxMIpBAiuiiEZMzzCQQglHXRjxMHd2B5uY37owSIZETdD+TrmmhPMimFwjO
	 qByO6NrFjYj2n6XInReVKDwcnyO9nC7B9IrCF2KIU2/xz8Xs59dM2K56ZAQbPy/HVQ
	 zcNfZ9Lq8kKRw==
Message-ID: <sashiko-outbox-263214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] arm64: dts: qcom: Add PCIe support for Nord
 GearVM platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
References: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 11:04:59 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("arm64: dts: qcom: nord: Enable PCIe controllers for..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-nord-pcie-=
fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com
