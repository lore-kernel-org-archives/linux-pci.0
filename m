Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738548;
	b=J8Y6eOr0gX70v5SDqcU4Q7xH12Ypb/jX3tjOlvbYocmvbMu2+tWMdc7oZsTFztFWVr8T
	 UnV9q7vjO99EW7wMnKC+Xa51v8KUCHguC0NBoaSP5G6BXmBa/owW1hmG6MwelxKPvKoI3
	 +i0vG9JDk1O2dj3v8wUk70MupC0+/0FjmsYsk71zIm8M6FlYz0jgpXaORj27TpCOox5t6
	 W0IVo6gQgeqFBqSCxYiJEtCju/QHQXVfVMDOJT3D22N0iSF9ZU6AxQ53gzxba4FC4Cv5C
	 Xd3o8W4NFWGTDVovzNsEQVGBJ3lc8k7ELO3FtvIoLi4lDZojysrHKWzrB5iJsXHJ4Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738548;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lQkww02KzoW2rxt5qnjtSD7+R/pccmBR3JMgUTXe7zc=;
	b=VrA3ANZVcuHAku9dZEzcsolbbcW5RBMCaT7hLAlIeLnMUwSRbxQtvHqvkPf82HAscyiU
	 QgGVoExk6uQbzhfAqdrXqoCj7pXG49ykOlDsHSWkV/6UK74HT1bL/l+5OhDMt24TMaGC2
	 5R/6jb81yk9/OTGJGW+NwbPcLcZhcjxWlhT9q4cJ3Sg3dgRSQl5UCedRUa1sR9s5OsDVd
	 KaBCv1ja1sGNnRMCIy55CXpTxQ3a+jb/4AYMAQyDNE04y8WBdEDTn5OowUh9cbJMmqMF4
	 wfoT3MM4Wr9teTl9dggSqOTV9CP8UMq9s6A5w5qE6Y2WkgPbqe8tVeK9ie/VT7sblCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=na0+yJS1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E818606A685
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 14:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=na0+yJS1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBA7E1F0092B;
	Tue,  8 Dec 2026 14:02:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738548;
	bh=lQkww02KzoW2rxt5qnjtSD7+R/pccmBR3JMgUTXe7zc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=na0+yJS1o5kqEQeBB8zBGVbGO2CNgXvW984Rckrg15BSRQpCo3f50esOom2vtuxt+
	 bgAFBz0acEF0WApmijDPc7RvAUVKGn+mTpf+kDMS+Boffdr6BeSrKRgDvkVr9aCJMn
	 91/6Rkmgnx+wUCMsZBNdIER6uokpDvJPibP8qJMSAS4c7pi7Mx9zolxKi6gTdFuO23
	 Bqrg7nbqTn6IQzOzd052k0W84UGSMmKTr8TA7WDVKKptFm0OjIxqO5RZYFKcKGQMUF
	 7CfPsnV28usspU7PtZztoeb6cHks3JBqCBdEybzF2FnXKRFjL3yF2o2oj8POqdATjr
	 m4VC18+2sfJjg==
Message-ID: <sashiko-outbox-256703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] arm64: dts: qcom: Add PCIe support for Nord
 GearVM platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
References: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 14:02:27 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("arm64: dts: qcom: nord: Enable PCIe controllers for..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-nord-pcie-=
fw-dt-v3-0-b77d42b85550@oss.qualcomm.com
