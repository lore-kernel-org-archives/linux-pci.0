Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946834;
	b=J8uae9hES0Ri/83wtlOyuiqcvOErHTtC/cgkeBs+oXTXqCVrJExN1RQqyP2nTlKA5B1F
	 gKxfPH6s6y3WZw/mVobemD7S8gsw8+Hrr/RqLlzpEeUq2bt61+LrPAaBQgVRiJ0ZC2UPp
	 HSjdtdtUwGVi4G5v5k9KMgeohsAPsMBjkkEHyQTgK9vYuW787E2uhMjDKaMoBOSRPdiul
	 mOac1tw/BgUKGUfHdIrUVG0j2P2RlCclgfCuYiRSGvG3y4Zpfg6v0UsOqW7Rpy11uhf/w
	 gPTRKbumx1ana/7lVmMJ8ekOgY3emRQlnNxPfjLJZqpIEwbBuf7OjS4w2PEXzYhCuRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946834;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:
	 Reply-To:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-MBO-RS-META:
	 X-MBO-RS-ID;
	bh=FnB6hME+vib38CCRL8jsB9Dw215PHEgnsTIBZUIWvlE=;
	b=1oDpT1uvBFaVn631xYyyOs2K/Ns9y0/e4Yrx5fIMti0mNBbZU+ptn8ESdAOMTOp2178m
	 ihSpQDeT0ZKRZStCRNlirzNjW6QLIdE17ty9y0UKS2W3vFi1rsRVUpGH50r0vmdAf1UCP
	 61cDz8Ud/W3QLsvqLwkagpfiPOYP8HhnBi0SNs1+QyEMmj10u2z+jCUOoGnyGza5gYsxV
	 aQh+msNeOOpxgAbIse0k5khbBgTW8z3fVcTDtPMGyRGZCz9Bd4wxP3f8s+bJjjnzmxSe6
	 Gpw2sOWv6SJrXV2skjtNVrLT/pBuhU4ObB7Xf9xCX6ZfQoxJ2607Tv+iOk8+WE081dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=mtt7rU7e;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BDB606A31A;
	Tue, 22 Dec 2026 13:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6BDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=mtt7rU7e
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jtx8Z0rMvzKm6h;
	Tue, 22 Dec 2026 14:40:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797946830; h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FnB6hME+vib38CCRL8jsB9Dw215PHEgnsTIBZUIWvlE=;
	b=mtt7rU7es1bkZxwwB0MDAqc8p0ZxVuv8Q/8eHHoNCx8l6Hp6D4mHwdhhpCqQd2SZYLglxD
	Q3s7Ijr4lkiBHXkP46z/9f2scNM0b0yeCLoIG7EeVV9sZW2x/kqHQpyRIlrpPDWqDSShqc
	BLqezf6W5eyoos6XWZpiHN1DQ4scEdZli8FfVhYW6NLCSLtwYQKxLw80TTt6Qvq45E10sx
	zRDugbikqpDI5tOF5fczokgikrpSyyhCBaachlEnEPG6JMJ9/YkThDZQXcfbTszEjawloM
	ef59sPNrkI693UHMhy7xq5Ckr2Rixsx0GyhOcYQJhZLP88KaZ/kcIsU+Gll6NA==
Message-ID: <317e23b687fd2904a5d053edd4cb80a96ad9b00e.camel@mailbox.org>
Subject: Re: [PATCH] rust: pci: restore the adapter's remove callback
From: Philipp Stanner <phasta@mailbox.org>
Reply-To: phasta@kernel.org
To: Danilo Krummrich <dakr@kernel.org>, bhelgaas@google.com, 
	kwilczynski@kernel.org, ojeda@kernel.org, boqun@kernel.org,
 gary@garyguo.net, 	bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, 	aliceryhl@google.com, tmgross@umich.edu,
 daniel.almeida@collabora.com, 	tamird@kernel.org, acourbot@nvidia.com,
 work@onurozkan.dev
Cc: linux-pci@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 22 Dec 2026 14:40:27 +0100
In-Reply-To: <20261220174130.1567383-1-dakr@kernel.org>
References: <20261220174130.1567383-1-dakr@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MBO-RS-META: hn95byf64y9q1m8nrfck83pn794pwfg8
X-MBO-RS-ID: 118f5b77b11852e9790

On Sun, 2026-12-20 at 18:41 +0100, Danilo Krummrich wrote:
> Removing pci::Driver::unbind() also accidentally removed the code added
> by commit 5120ea00f3f7 ("rust: pci: drop driver data before remove
> returns").
>=20
> Restore the adapter's remove callback to obtain and drop the driver's
> device private data early.
>=20
> Fixes: 9e6b9ff01bf6 ("rust: pci: remove the unbind() callback")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Philipp Stanner <phasta@kernel.org>
