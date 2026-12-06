Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552166;
	b=FZDKapV91+q49adl+tHLI6kfqPYkL4v+rxlj7WhAcNGCMf0Tl0lbkxyEAGy/zlwJTXtu
	 qYNE0mouWCfbG8KHLF5+HKBA3j9vMETytUkm+TkSoACEF2nJtcvfuv9qfrb/3TTI3e/Fo
	 fJPIE50fjk3oXYCH53jK2BLxQy4GQE/kBz3Z62mPqVj8gLsZEYzBuqcHjdhZFSsG7tC6L
	 w/xRABIGLHC+nsXdTtp8Ky3nRbrKd8PIF5XKA86/AaLFU9e9dv7iwq3P0PlKIMxZwRDOz
	 2teKPCSV8I0jT+I+2jFVaclunQEKcE6RXny1cyBgRNm9IOwdgLsn4KLItk6u3jZyomg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XJn4xAcZjj11zmFUmPoUiXBxI2c5E/i6GKXcbNP634k=;
	b=aZEnZAmOwN6OuuL0Oc/m3WtcdCnALmdBxN1mHcPXbEqsychicUwdr9ZT9wBXN6RtGNgy
	 ePdn+xF9CoW07D+JlyvkdAbsxVo2a4M8UkfpKjzq9CmywSFLH5hEHb3hQkF0+WGaK1dle
	 7qt9djC5YLWjplIBgckDk3NDo/X35baG8aKqRBy3tVv1SJKNHp2pk3Q5z93RhqVhuZmMB
	 WNmI20R7horBdMCiDoDPZUOaMBjTZXhyxH53hj8IfJpUW0w90IeY9UYBUySfPRdy1/1yr
	 hs3wng7WkGityMIgD3d2+rBCUp3V8GwOxFZUPiaXCNKElH4zfgkp+K55wlOtQWIRrWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mE8X5riD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE42606A31F
	for <linux-pci@vger.kernel.org>; Sun,  6 Dec 2026 10:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mE8X5riD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3011F0093B;
	Sun,  6 Dec 2026 10:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796552166;
	bh=XJn4xAcZjj11zmFUmPoUiXBxI2c5E/i6GKXcbNP634k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mE8X5riDtyv81UQhsRD/l5IAa7LukvmmUJaF4AzRgM7N4DesoKywfHH5fVDH6VET7
	 XqfHFS7gJShLZcmI8Ahb/xIAxRfaeBrm1KTP7WDV3URE8IHvJ6ikPIamZQZtv56SQ7
	 iAC5Exa2G1NqRf7OpYPUm4aSUwmqojXAM8ZZRGpX/iF4SBELg7XI9fycQ9lc81nDqs
	 IUFIyowKhN0L7+KrO0wK8b+ENDg/vaPg9dTtzo0Uc6rnyU+KTDG1hKbQghaetIwDMv
	 dUKnS1bEP/eLJrVPYxEOuNvwtpkMJzh7/FC/sFn5rgxTaCkaXuwyElD3xokEvxFRak
	 TSmWQasoehH4w==
Message-ID: <sashiko-outbox-252346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] PCI: mvebu: Reset Root Ports with PERST#
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261206094043.971494-1-rosenp@gmail.com>
References: <20261206094043.971494-1-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 10:16:05 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("PCI: Save Root Port state before resetting it with r..."): 2
  potential issues (2 Medium)
- Patch 3 ("PCI: mvebu: Reset Root Ports with PERST#"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206094043.9714=
94-1-rosenp@gmail.com
