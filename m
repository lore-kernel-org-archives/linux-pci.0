Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370254;
	b=qmmJcbqJav5WXi31C69eH5VQiU3JBYe7KVMfnsexf+tyXXg7odtaZv+THzfbEilarHPV
	 9zcjAlgFHeZ/+94jCJ8ckHBjwkXwvLs41idaFSWUqawx/8uv44QsDB4jpbh2XTHS07kwK
	 majNxu9v+myhuNJ+HuJ2azy10qUB2Tz68/54n2bImuapbu//3cCg1+/JWf25SA5ej+UqW
	 8iCvPOxfFIXIR6TH/bElCjL1ZlQB+7zWuPLQcr/PF3yXBT6HZu0TuHDZ2G6KSvYu2fHWq
	 scxrZMBoiFrnyEp0Vyay5pM0ZPA7Q5529+LeZcxO45ZxW/7d/zUNgjPD6hrplkbFv+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8lA4BYXuXwYEM3LTdqQ2btxedpGc9M3+bSzngZvz4nY=;
	b=0nA9eor3yVWrgsVjSIcq/3OY3VmfveX/Bbr93SVwTP1nBhYewehCiHRb0N3bGm2w2zm5
	 6W7yhRMustMBMo1HEE3RiDC1r/m0XEtm+ls7Ymb3CY7iKX7hvf18I+9Z+T0VRq893CnLt
	 d0GIrvq6bQxey6heph5/z0HDGnjd406Tjd5C2GHsJPG0KBGaR6jCggupYB93861UNTRgh
	 /xyjOuDmSdo8szYtIA/FBcQhVTZxEzqp/7dsEnDHpGF/r9yqEY+Mn2O9LoMy5LDxflbZo
	 RCyyhcRys4Nj69/oXYrKjuHPZ9f+eXC1tpFJLU1Q3U4gwDd+QkwMeQW/fwjQrzGAhwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeNnKA+v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9BD606A31D
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 21:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeNnKA+v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12FCD1F00936;
	Tue, 15 Dec 2026 21:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797370254;
	bh=8lA4BYXuXwYEM3LTdqQ2btxedpGc9M3+bSzngZvz4nY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DeNnKA+vMDKUeEtHe1EdFP48+VL6+7XdAc07nos23AMJvUnZdGV1IxduxxPG75tS8
	 PGP/dLVQ8qYpflsY11OncSoVpu7F7crNAMsgwqZ99gHfefLiEnsyHec1MInOvd6N05
	 hraMwrjr1JBxt7BRioY6mSVuLrqQ6w6Ytbt31bgjMggHhgfxsLctowcoaGQHLv/8If
	 WWgmqPPomQJsRMjPmnkEovSa+t6fhOWb7EnaVIDjZxP0DoeAHAGaetSI8bx6EOH5gh
	 u7dCvzqozFRQYvykgKzdqWu3ukaGoPdMpzQObMW6QID5RWAd65wsokgtWTo0dgPmT9
	 whc8d0b6HRt9A==
Message-ID: <sashiko-outbox-271461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: aspeed: Use fsleep() instead of mdelay() in
 aspeed_host_reset()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mo Elbadry" <elbadrym@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <1797369397.series_3_pci_aspeed.00.elbadrym@google.com>
References: <1797369397.series_3_pci_aspeed.00.elbadrym@google.com>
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
Date: Tue, 15 Dec 2026 21:30:53 +0000

> aspeed_host_reset() is called exclusively from sleepable platform setup
> paths (aspeed_ast2600_setup() and aspeed_ast2700_setup()) during
> asynchronous driver probe, alongside msleep(PCIE_RESET_CONFIG_WAIT_MS).
>=20
> Holding a CPU in a 10 ms busy-wait loop via mdelay(ASPEED_RESET_RC_WAIT_M=
S)
> wastes boot CPU cycles that could run concurrent asynchronous probes on
> 2-4 core Aspeed BMCs. Replace mdelay() with fsleep() so the thread yields
> cleanly during the reset assertion window.
>=20
> Signed-off-by: Mo Elbadry <elbadrym@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1797369397.series_3=
_pci_aspeed.00.elbadrym@google.com?part=3D1
