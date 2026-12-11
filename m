Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947560;
	b=zLFQ0cpZ+NHKqcaEYmGPEsRWuc4R/SL8Qlv5tloAIFyz7zwraO+kQk6A5B2Z5jG4REiC
	 uUF2IlrHguJSKkF99rTaRjCvZKUeqCeOYeSJBNT+kiW6MpihjENjLZw1KFjdnYCl9fzgC
	 16X6jssdEQjo0TY2qh35ig/NuplDR5y9zo8YQpauAVisizeziM6kj/4i9jKcCNy0YRgfu
	 WwyoKPKd1pqGKaOP7VtEm3zToO6caZSfifSPvyHUdBwA27vfftfprk0it+3BiBtpdv7Ca
	 Lw5uJd+/rztAPR1dkzup+++sdz57EPIwfNtoKXFuap8jj1puHelLk6ZVL65pfiqv2Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ere4OnMQYWbCJVJWRLhciRkH+hH1Kbb771OaEcg62iY=;
	b=SPSn6UUE2kCkTaJAxwcHjGAmkUNoNacr5MmFkG1JEW6CpBl5a8NA9rVlOQn10dl/iocw
	 iuAi9rQ4oygcN6l7V6xpHXTQ60T8zwqbPtJ6OTLR2s2OgiJJhRZ4iuW9hCP82vnSMZuaC
	 LtbCQxUJxPO7AJMlYOLEoZGxAPGWprz0Tks7XXEajsC8NUMqwS50jBIUuQgVe2F2xTk8T
	 KToBGvJZ7/voi7fWuApTLtnEEswce2REiJui5YZUzX5ZrO5uTVXDO74B2+GNQV+kulXMo
	 +jnqpB3Npjabrnp5We0+oSZXBXDiII5jsSzj0/9OlB0xJMclPq5XIJOT5NrQEABNYnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nbw+Dzlw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FD0606A32D
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 00:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nbw+Dzlw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBA571F0092B;
	Fri, 11 Dec 2026 00:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947560;
	bh=Ere4OnMQYWbCJVJWRLhciRkH+hH1Kbb771OaEcg62iY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nbw+DzlwYwC1NjxiwQUo9SuVfttiKO6JybcaI7UAelqSqKooRpr3j8UZg6ucwzlSk
	 9YlV6irAcaufQxZs30k7Hs0vwTgxDEBzGgnn06A/Eqz0zMz9k/YuCHtJdMqKpcwhef
	 zRXHViZUTuke7mTbZV7sWGlnkr9iTrD9SaesW6i8/qvvWTEgaWf7NUJd7lA16TEBvg
	 NlszHwKUjPaIBZG2IwVFsdmmqOi3XteeOPcrVjuu1eWm7s6DlfO5ftN9zpZPlURsrT
	 xOH5DfAfk6oD/0+K4Mj0OjNyB6xholNmGOVfSpWyqqZx8Y6Zo3q4anTsWIcM8aL/CJ
	 IZqb4SUrN0FGg==
Message-ID: <sashiko-outbox-262237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] PCI: mvebu: Reset Root Ports with PERST#
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261210234128.373447-1-rosenp@gmail.com>
References: <20261210234128.373447-1-rosenp@gmail.com>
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
Date: Fri, 11 Dec 2026 00:05:59 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("PCI: Save Root Port state before resetting it with r..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210234128.3734=
47-1-rosenp@gmail.com
