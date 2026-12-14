Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279583;
	b=D2WDwYgul0trSV93tE4Qw9os9I84LMlKjl5rvujITFT/fG82eymqlGNebrBFgiN6GZsi
	 wbcP92eXylIbkrz03lw25rOHAAQctPeWufK/bFAPWImMy40S7V1OKjwBj8qmNPrwlAag5
	 qqq3BZVxDddQnp3R1YjbjPWiysY7Wx5C7hKxLrVz/pZMK9mgKbarEMBNL/k08ed46gEG/
	 ysYJUO86C2tC8GEmXC7XhwZd4PAF4+zYlkjyKY3fxqPGIVcwn7cM6Y6dtn2KwQv0rs6oO
	 OMZk1FrFLHrKre30DT4EOwOSX/uHMyKnwEV0u0Gdss5q6p/Pv/fPnPLcrVktbprmoEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rd/H0uLOt2zEfPubaTOR5Wiicr37e4EU/9pWwt+lwmw=;
	b=WJlpg1DqyxzmjQ2zNwsLJLI3ihGgkWKUJGE6Ph40m/u+8Hbd8RO8fq5NtaOJ3JnpHw5u
	 wUHcvtPfcr+/9Pz5pdWMl/0LGsfGmcJ4s+SzuZMD8P5mzIP7S/iNmFYocwbD3Ydkrv1Iu
	 iYMjDK5ZZuUkzy2XkFCfcSwKXzoXaEgfIgSz7jVzNN9g5nLnVKbahRJ7zfWOirkMtdpaG
	 coLP5uI4apFc9ZnhcQ6atlxJVMDbvV8jf5ENqKeRwclUKgtHcQGDl0dU1DGvkNpbJTzY9
	 zX6ti6E0VEavuv7xFbCQRA8SY2q7esx3ZzfstQDssdtgr84/CRcsgdtAMQ7KceTkn1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnKYkjr7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAA0606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 20:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnKYkjr7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABBBF1F00936;
	Mon, 14 Dec 2026 20:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279582;
	bh=Rd/H0uLOt2zEfPubaTOR5Wiicr37e4EU/9pWwt+lwmw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QnKYkjr7jtIIA3JyDK9L1KvGduLjLBfg/R55peh3P6RKqJ8DwIeb2sxw1COk+RxW2
	 bu2r8PWXsA4OJwMu/ij1YFj/W7f7x3XTuEIWa1lq0zeFN3C9XYlSLeO/m1t/ZgHCzK
	 TLU2rxNXzwjhgrcCo4PBBCRil6eR4gRXN5g/znwKtcYwX8gDd1ampRQgPEmpQCuuSV
	 tog0vxFTNhIieHq0jyCIWh7097kxlrtMrmhe6GFUCANXLmW8+xMw3Wmtg4K1eWX0GN
	 +4IGCd406G80+9P/z80/BEmQ6OKe3wCjRi49qN8+GelinJh84t64nqUw9rniEr5xbK
	 RzSwPSWwQiLWQ==
Message-ID: <sashiko-outbox-269421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/18] selftests/liveupdate: Add PCI Live Update
 selftests
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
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
Date: Mon, 14 Dec 2026 20:19:42 +0000

Sashiko has finished reviewing this 18-patch series:

- Patches 2, 5, 8, 9, 13-16, and 18: no issues found.
- Patch 1 ("liveupdate: Export symbols needed by modules"): 2 potential
  issues (2 Medium)
- Patch 3 ("selftests/liveupdate: Build objects in $(OUTPUT)"): 1
  potential issue (1 Low)
- Patch 4 ("selftests/liveupdate: Support building the kexec tes..."): 2
  potential issues (2 Low)
- Patch 6 ("selftests/liveupdate: Support test definitions in vm..."): 4
  potential issues (4 Low)
- Patch 7 ("selftests/liveupdate: Support kernel modules in vmte..."): 2
  potential issues (2 Low)
- Patch 10 ("selftests/liveupdate: Add a test driver for PCI Live..."):
  7 potential issues (6 Medium, 1 Low)
- Patch 11 ("selftests/liveupdate: pci: Add a test with an endpoi..."):
  1 potential issue (1 Low)
- Patch 12 ("selftests/liveupdate: pci: Check PCI config writes w..."):
  1 potential issue (1 Low)
- Patch 17 ("selftests/liveupdate: pci: Test ARI Forwarding with..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, 4,
6, 7, 10-12, and 17.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182938.3188=
494-1-dmatlack@google.com
