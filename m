Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855220;
	b=Gw6aiRnDu5SxfA2CYmYeM7Jgq8jZgyn7jKu/X4pc18U7A41bmcj3J5425SIen88HsG7Z
	 O4+sb5/c4zM2n2oyD7/ExU18CZhJSPkZPUisK+mlk+3whc9iKeBctADH7u6RShjwXvBhz
	 6KHOIApy7Kh6UCivdquWOBiJRC8tuicXrcU1OpYKpqKrqRF8+kM95cACLn/JE+lsVq5U3
	 oYsDe+mVf3G9+9B/1ndbXYRidtRYFlFZDK74fTQfVer728b9vAlpzSlPhvsqXIditQpLc
	 fWfCie4e4l5RtBRg8ObDyT460KaGqZeC0l4qCSxcWL9ZabD5DNuSL6GwEH4mNoXgU4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855220;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gwHVXsloL3INkiXd2lYRaNzIlTXbMWlgPfg9JDl/jRw=;
	b=vRzUeSLPbBEwYR9zAZyv9VNnDTmhYeZ3E3SyDKbpgjtW46+uwLXhRnUw1oDldNBsr/nZ
	 BLbNNLsEuDr53wwerRl39NjM00VVj039RKKXIXivb6LsdMlM+VVO4WhFN9qqCyAS+H/XK
	 nV250IoHOxTsUzsPjDq10U2RONj/DbtSpPYcd4u2vKanPa9nzHFz71ZyfaQzHmqnzWLLU
	 0q6bADTJT6Q7mzwHq0ZTuCOKE16BWNCPAbJ8lzxmZz6sH9asGl+UgB3fwnErORnWZQKwp
	 y4gNSjvahOsiQ9x5dvyixE9y0oVd786vySKZ+a0jX5fKgPq2iI1hb/WICRvY9hJVKZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgKqJTuG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34D1606A31A
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 22:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgKqJTuG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72CB91F0092B;
	Wed,  9 Dec 2026 22:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855219;
	bh=gwHVXsloL3INkiXd2lYRaNzIlTXbMWlgPfg9JDl/jRw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QgKqJTuGNxtyys37fx30/e9IfkXgtrGW2PNXxaD9swJI2TdIU6kpOGnUYm59afg9w
	 RhMT8sAGh8b8u7/f4Dzi3dOhv//5HdcL0kaf3XGWXn5BnmVLl/+PcdaT+GciVf0x4l
	 e909zyGX1eQQ4+PxIMLlZwau/Nri3XxWmoc5EbXlY6NM0Iyfw7M1yonJxLtd6ptyt/
	 RcKwcKNZ3LrE1Gr2JuWTTWTibvG/Oq1LFPEiC3fdo7UhX4T3nRhNriSA5qcZHjNUp9
	 Uk6U7f4UijM9Ev5fPwlXjkwucQzju4J6V/MWpH1lHxK7gsStrG5GpkabVSMkwcST4S
	 WHHA/D1AllFSw==
Message-ID: <sashiko-outbox-259795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/6] PCI: Fix optional handling in resource assignment
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261209221011.2413-1-ilpo.jarvinen@linux.intel.com>
References: <20261209221011.2413-1-ilpo.jarvinen@linux.intel.com>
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
Date: Wed, 09 Dec 2026 22:26:57 +0000

Sashiko has reviewed this 6-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209221011.2413=
-1-ilpo.jarvinen@linux.intel.com
