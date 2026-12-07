Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641287;
	b=oqnYcCxPt5tql/EJJ0/kH8LMMeeEe5xsXwA6FUz1uOH3DlWp0hiDNzfjKabxd8gEJ1kF
	 ZL1BFArxbMQgdj2ajv5DCbDutz7WBPTVhKiCVZsKomw40js3RgubuNLJxltmyBDu+RsxE
	 ArvzmVpSIs0bcyjBJ9mMv13h3/lpY8+PQnixTFIrEPWcEVN7erMNvn4yyogp0SEegcr5W
	 wMaqrg1xSw6w0G4z49W4ipv37jvO3nm38JJj5gHL1oVoZAIXVokXHmMWAKqJeRHHfkWEC
	 RTYpxZBma24n7I7XB0x/wxeNLQx2LnQ/HawKS79Edt38MrXPiZLmCcgyXaaKYCgsLfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cTJhQY8EXD2qRJtXhHxNqBvfxexN3dd5yD3Fu1uvD70=;
	b=CbYxuIaFjXq0NFybOwslU/M40hD9Fced9EBpRZFuR/xhQzRQkBdkRYmjLIX06+NIQXHb
	 8spb6Cu2xZm/exAgMe8o/ZjS+cVuhvYryMwDIe43u18B4WHgQzshtDFAeM9ekTn+a2E1G
	 9i/iQzxR04hSNDxRrLJNAigtaMDTGTgWrrOrwcma8g9B7UZzDW8DDEMpBvUk+rDdozdLQ
	 vM6ffrb8xUSEBi+FHyaXs9LQCfDlkPE4kQKO9JOjaYBiUEmN65hrURMlGI83360+irAR2
	 HfOtzr3cgoGYd0IBvC/f1LuXEI+HEeGElMaOzu17Je5xm3W62nJsxAwUUAlZoMjC7YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWqXmMH7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C1F606A31F
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 11:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWqXmMH7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E882B1F00936;
	Mon,  7 Dec 2026 11:01:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641287;
	bh=cTJhQY8EXD2qRJtXhHxNqBvfxexN3dd5yD3Fu1uvD70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jWqXmMH7LcOLMI1mwqfzeqqXa2+G4/c+I86mIxDlgrLP+Y/StQM05HiaGdKsywjMl
	 qoyCf+k0B85b+wxmbLLTcuvc5tclsj6OWkLfltqYQD/1rrZnCNKwi9MfRm0ptXMAPI
	 Bmh8wt+UBdxCinIWJGzQAmfz63lASvB8hZQpYDBnHsrH5tBwDJjksEZWaTXIvurnA1
	 3YC6Aht+ZzYBt7Z3u9X4zr+nSfJfKylwZIOgqPwZOmHkuyhRGGAgJKqR573mxnwq3r
	 CfGFQRftn4FzeeNAOYeIm4wGIms89woBvQF6/B4NUGPRWqM0+SAKqECF37AjbHIcpA
	 8djWyeljyZ37A==
Message-ID: <sashiko-outbox-253840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] PCI/MSI: Allow opt-in domain teardown for
 pSeries RTAS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Narayana Murty N" <nnmlinux@linux.ibm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207104518.55726-4-nnmlinux@linux.ibm.com>
References: <20261207104518.55726-4-nnmlinux@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:01:26 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207104518.5572=
6-4-nnmlinux@linux.ibm.com
