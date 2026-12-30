Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612420;
	b=ao9itEuMKhqTbujRTndcsr3HApz4K0E2rriUvDzmUo0doajrlQeZp0ZY8Q+FtyMfyrBN
	 XaAk5rUxMipH27KLxsWSRHcUjJk2hLsRaBYcKTOKZIEuCGrgl2BB+IDzB70CnZDIr1m2b
	 eABBLRqYqDtFR0ZzeTJdWlYYLUsARMuYUj8VKvY037m6anahnEKE/VIBn9WORgUPNiTUE
	 hMqLghos5xK/EptQgXktR0fWz+5ujCLnkuCOTbqk0NQSS7BZRFQ4KTAZ/t6+iWlJpCkoj
	 6sPa4ZN1Yy8CLsOdJYF2RkWfElP0LJ//CJwHuyYwFxQPtbgY6pE9v4fUjA/rahNEjqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612420;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2APDKWGEFoVFWwIfovCLgbYfTwGt/LGx7zd9SPz/oYE=;
	b=fdWVzMzSRJA2irrEnfs5gz21fPYErLSCFj0q3Fbe+sRqvMDyE9Gx5lodwR2yQDFogUlm
	 BjchJY/Ixefiu8Puwqa71Ftn2Hp2HwbY5OxxTcs82ZwnbK7Wh4CI3SM7rPfxctp2OG8NA
	 cA7E3OzDTsm1LPEK8QlJfJqhuzflI8OdEPXQfcw/MtXE6a+Qi2S3j45P1TS8uO9GvHmpx
	 m14h3ykvmbkW5aBxCV+Lw1hcHYv85+AJSOqLfnAg5R8xM33V3UwCssb+aP9Qm+5gTn8CB
	 Vlqj/bK3gu6jf9VhvbmXcJjVMoUlICUsc3gb5JZoyft6XPeCIDwSjwepJSOqXhbrWrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkPEk46G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4708E606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 06:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkPEk46G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA1101F000DA;
	Wed, 30 Dec 2026 06:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798612419;
	bh=2APDKWGEFoVFWwIfovCLgbYfTwGt/LGx7zd9SPz/oYE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EkPEk46GRVbPV5YY71IomSfgTMkjP6juOBUxrjf1i6RoZkzcN0Zu1BnYQe2EDY5I+
	 vYlF+gN8wdD7Ai0Znkk+rPXdi3X/iDvscN6j2j8T9rCB69mg8ztuMUAWdppNHcS3VO
	 Kk4gK0hk5v9pvyDR/pXAJroZFNUVMEG2VDc9SdC87TWGy5baR6SQ6e+AxqsPArdCEA
	 V6nwYxuTqfbjXDlAsZSlUZqZ0fx0VlC+bv5ccXE77j2pondns8x7F4BOXZVjB71VxQ
	 OPyj7Pud+Ixo/1zsHvW+KamsVz+ka9OoULiaxxL9n5u3XMVq2pNF+Kih/HOXMZLLl/
	 DKlhY/UV9VlDw==
Message-ID: <sashiko-outbox-292364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] PCI/ASPM: fix the saved state when the
 configuration changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261230061927.1659072-1-rosenp@gmail.com>
References: <20261230061927.1659072-1-rosenp@gmail.com>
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
Date: Wed, 30 Dec 2026 06:33:39 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("PCI/ASPM: Don't save Link Disable when the ASPM conf..."): 2
  potential issues (2 Medium)
- Patch 2 ("PCI/ASPM: Don't save L1SS state read from a device i..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230061927.1659=
072-1-rosenp@gmail.com
