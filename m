Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065103;
	b=nbIDDO5H/10TnWQpqulWYLEDgtsRrtIBAK5lmf8mdj3t2zRYvlrt0+Bw+jfiF8KoDiaI
	 9QKfZQfM2eqKfIoIAaGnVqL/weGzJqSLmNl25ksPfR1cC6gA0it6cOctBxdNqE6ofnOgz
	 ftLz6z/eXUYm4StlXW5kGWWRpVc2QdE6avA5N8BHqPR1BvfY6jjJZqnebe41b2a4kCbSQ
	 Emvsi88Gx3USn+KZgCRX7yzDe5kg2viWKnI5YWL7BbkrtC2oIuPeBZjBLB6f/IA8ttcEg
	 L/6YoBf22ce+QiodFmRnaeJZmi4R8yxuYQ0CcZBcJnBhTuaQdZO7LLj3CHW6lq5b8yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FZQPHHYjY12GYl8XLIpF8F/2me/Wa1P0bwSONyp8kIs=;
	b=ZYXbFg2jal5WhBac9YnQUCDjGWm+k9Udji0mBNqYcHNaL87vynOnEDirkkcu5uYiCaxo
	 AqowSLGUgluKUHOsXRdA6J4EWkqphgZuLuxM8P5AgeyFvNTI9swnRS4rcqJxY+T6PrGna
	 LlctKiY09qcpbTm5xxifiZPyyhUu7c2EFyQCvkuamLtz3or6DsmeUXt2RrKQhPYbf10lg
	 fgQhRH1UjLnq9+fgsU9kv61LU1gP8hwNF1qJZIdz8JS02oF8xTXJEYBaj6jyPufjF5diS
	 gwN72QQv1x8jpIipo4rZ4Eetm8OwbWP+9c/q1//cduuJdS5XuHFVWX8NKfSqp9Vv8ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVoAiJfB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E508C606A325
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 08:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVoAiJfB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7021D1F00936;
	Sat, 12 Dec 2026 08:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065102;
	bh=FZQPHHYjY12GYl8XLIpF8F/2me/Wa1P0bwSONyp8kIs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GVoAiJfBoew6D5Yn85HC7Zcfj3Y4PYp7OGBmwJBDN3/jrT1QGslY6654pk6oLfxCb
	 86ycL0DKGxj/8W+opwiBiEbgTNgVcLH8cPch0KG9+fUIUqU8QzDByHzvGiPsonyfSB
	 fuLIPMFXfEkVQcAwLjTn3lgLlPYzkzmYD7nACa3x6WqG9W635d25RSMHeRGqofyy0Z
	 VGWg/L9fqXSRBqTtgwiMGFdeR/6pjsBKVVBhLFajoPLHyurWDUwqrmBJI2Ti9FvaDW
	 52eJzm78ahQqu8ZgmydQfKt+p77x2oti1FuttnKJWZQigWKcxUBkHF+D6MmYv87Txm
	 FMxPCfCWae+iQ==
Message-ID: <sashiko-outbox-265237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/7] PCI: cortina: Add CS7542 PCIe host and PHY
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
References: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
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
Date: Sat, 12 Dec 2026 08:45:02 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1 and 3-5: no issues found.
- Patch 2 ("PCI: dwc: Allow a host to reuse a configured link"): 2
  potential issues (2 Medium)
- Patch 6 ("PCI: cs7542: Add CS7542 PCIe host support"): 9 potential
  issues (1 High, 8 Medium)
- Patch 7: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 2 and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-cs7542-=
pcie-v5-0-896fa694d6f6@gmail.com
