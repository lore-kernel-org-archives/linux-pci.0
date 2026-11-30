Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043214;
	b=VXWqdZtJOoBql0JeyS0S35zGWbi7wxhBRT81WewkwouRGSubtBD5ajORsT0hlXu/TovB
	 aDnWfF5/V+AH8Gf/WyyXQYJDX11SUfQ/YkOQpuxA9USgym12C/LM2cFwO8xZTekfHJ6xd
	 bSjofW6E9uap1P0bu8sZbo1aDk9Ld3BKGutv4S6Ur65kPe4Xl7gx1HHu+Hq/iZeZZJn3N
	 X/7VkgfTkS7HUwA5xZ+orVtj1/hndVlFtB6uiyybaAV5Wk+VzvSj27QXeKwkVKvvdulPW
	 EvuAfdClomT+fjgryWqShdnFXgGXjjvdNx6ejE5aB/l96WO0x7NHrE/hTWo1qCew3GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043214;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=N/VMht2RdDYV1qfpFkn10idJcAcFpnfz0tVD5ZIYIXI=;
	b=qhUeZc0wGy/uV4XTbgJqettWQJuJM0nZaqBZ+4P/F9yFgcnMN1e6zIdAVd73eaxUiadd
	 vQS9WUN/JTtuczhoU5QdPT003TxmorM1lDUVhzU9bsg3ojldDsfcthZanJfC7jJEdvHbU
	 h7u1VkNWimnNdNCFLOXqAFEceEePphPWF6Q8tFvveqi4a9DINNWcWKxt+IFJDSsL2YTrO
	 QlTuEsSwgjwMUN8QAtdMf1egF+XtB4/nNbCzXo5PavllHh2c9c/73BOpFchUjRkNbcnib
	 8Al8pMH1ygsuLcdTfCg+cIGHbnjFHEZ0xK1KIE0nk8KmynbmLCnpK1X5mKCvWlbABUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7E+9fX5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EC0606A339
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7E+9fX5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949FC1F0093B;
	Mon, 30 Nov 2026 12:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043213;
	bh=N/VMht2RdDYV1qfpFkn10idJcAcFpnfz0tVD5ZIYIXI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e7E+9fX5nDHBSQd9HyoOcESzlXElWDpNwtZf0QmeQj9z4m9hitKJohE23vXBNN7+w
	 JfpyhNaxMqffSG6kSQmnOsq3cmCbQUCcKxHtP9mOFpV2SQexhw77B1SZGWX28TufDE
	 DPLfHHBpYGbZNlGL/cfxl7xXvGHCZeYE/xUMiyVfN1JFffjL4mrj+OuO7etz34wE7y
	 Co8/bltYxjYEGrNt8r8NWvH3Du1Ad+N4G1ZUQozn8xsbZ6XpRbZ8peIxTeLMhrndlx
	 z76WCqTPRcXdPBoj8AfokmJ8WzrkvNO+FPSPmcXuwq7INaKjuO+zHiX//tgEYQV4Nj
	 qarUNPUYY0HOQ==
Message-ID: <sashiko-outbox-241103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com>
References: <20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:53:33 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("arm64: dts: qcom: nord: Enable PCIe controllers for..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-nord-pcie-=
fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com
