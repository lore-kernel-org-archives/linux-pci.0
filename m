Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750804;
	b=zi66KnRx34AdDhcFAmN1rWOtsAsLXc0Jc/PIgqoV3BqdWwetwYXSByJm/IYuFAIfGY+M
	 Js34MtIIe5vo8ZLLmifN0qkohPqo0O1HMIAKkfvssYf9cDhjBVHz/uIpnvRrPvclJ5dvO
	 DqBkjGGF2Pv1DWJhswAdXj1+9r/srMujyOPSXNv4GX6PczvEvOPIDZIWpoS6hMnQgDWnD
	 v6GPWdqQ9JOUw8BEiQmIxKJf6bOVmF6zB0mZLkZKdFXx5dkuGQOyVeHnNirrm+xc92PKQ
	 cfs0Gbq4u/T4iyesGevowb3/IAvRN6cTzc5XpIVSZc7RPxbDzD79WY8e6s+7hsPAbKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VsB55qJ18+sxGgDu6M0+5pY6goPNC+QKISUwlGgL2OE=;
	b=cd1JyD6dYFH1ljmyGb4WA60Yc9v+jcKmg45bEWQWfvViq6lqxvOko3Xj2FI+kVO6yFj3
	 iv0IZlJev0+8AXtg2DbBRi4KxZS6/L9nWCM/f1jVdYAijzrwspMbijxLjmseB2VImAzB5
	 6f/hYpX0wU7mN3beX11sTICprwSMlbCrAKYbXgqzf7iiZzmOePwMNqdzSxRDA9RUnaYbv
	 912IpYgM1Y6+uzuDEyLtnMTOlsOrQcWCxQRQSk1iow8bdX+5lmspfQxz4yeFkhq6yIarY
	 gIb+Whj0qguu9ov3Tuyb1O5Gb1RxzBPB005EN4ICB/KIuwTW3MGou5KZFRQK3HI410g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtSC6g8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC296606A32F;
	Tue,  8 Dec 2026 17:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtSC6g8X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11CA31F00936;
	Tue,  8 Dec 2026 17:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750804;
	bh=VsB55qJ18+sxGgDu6M0+5pY6goPNC+QKISUwlGgL2OE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AtSC6g8XJxStYwK4hXCNgVwQ2jwqDo/NyZNfsMfi+oZ35VLV39qfkrnSBl5Ys0RP5
	 jBYn+2T718aYNZdmTO7I5DepfdyT4y37rE632HugMqDzQZrD3paadqu8rkCyn1VKHW
	 qg5bzfiC9qQOXBsrUwnuh6ibtSDMUesm0AOECTOFmefRzNkoIzkBl89gaeeX27ylDA
	 ipZMe0171NBsMxioUP9bpGgk+IvEWqg+VzvASgGeIZe4lJNwIxG5oEat+9cN485jpE
	 DAWfowlBRjb1iX3b+b2y8kRJrbadHgO6ROJeoy0pgKfGgB5jzQFSyxE2DBsL2JIk7W
	 zt9rbBE/85Glw==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: bhelgaas@google.com,
	kwilczynski@kernel.org,
	alex@shazbot.org,
	xinmengs@nvidia.com,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	driver-core@lists.linux.dev,
	linux-pci@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rust: pci: let drivers opt in to driver_override
Date: Tue,  8 Dec 2026 18:26:37 +0100
Message-ID: <20261208172637.922115-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193147.618146-1-dakr@kernel.org>
References: <20261206193147.618146-1-dakr@kernel.org>
X-Patch-Reply: applied
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun,  6 Dec 2026 20:31:03 +0100, Danilo Krummrich wrote:
> [PATCH] rust: pci: let drivers opt in to driver_override

Applied, thanks!

  Branch: driver-core-testing
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/1] rust: pci: let drivers opt in to driver_override
      commit: 8eb4e7133d46

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is in the driver-core-testing branch and will be promoted to
driver-core-next after validation.
