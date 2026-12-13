Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185293;
	b=fpTaqrntVWPxuB4WLHElfIj6NfhGLCCcOf0MD3kg2Rnfo37U9syjUnGrpX5WMGb4PEMD
	 AC9pAXg2lwrJXU2vEP52kWzjX59qQjzi81k9j0JhtKM97Z5y0PjyVHnjJ95BnE/rOC/8T
	 R+CDXTqv1nNMHlSbngcw7wDlKj8NeJ+t0vvWg8EXToabx9M74Eqa8HEunF50yIQ7TlMtN
	 D2nZz8LSDnT+IrLsTYndioAwaUlFuHi63MaS9eZ43/pFyGdz5CW81+Ixv6Mf6GjnK89fv
	 3yYkYGDdjIw5xE7Vr0Li55lG7DDN5bTkMu2csnatuNFrnkEift0oNA7YZInDjoLfISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185293;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Zln/Jm6PruFbYvYyQhLGUREbmLZToECkUPdf0uYgOD0=;
	b=OxpTTK4EGhgrzmc9faOsjERwbEmSYPxf4MqGXy8YdtlMJr+OStfFjFybSOlVbEjsgm2I
	 aybSHAbUFISbWCIpKEPQ8jP7d7Ap6qjkxiFdab/pzFbz9rRvBkKxaPnOFEBfLztMerqdL
	 iJxvJ8V7OmKJgoMZ+6NSPqJOvOqFmzqJ+/SUAJICFw3zd9qbU/wSLj5sCq0SgC9sLonvX
	 BagPxub8UAsF8CwTPbUZWGJ4zQ2lqaRGkCyEoBqea7jkaLhVE/mx9SlPbFplAOBX7CA36
	 iF06DMFC4MRmgNIKrIe5Is3/qOcc8YAGuqjikCR+eJJ6knfssweglGQ+KtsA276P9Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8mkZGH3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F34606A330;
	Sun, 13 Dec 2026 18:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8mkZGH3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B691F01576;
	Sun, 13 Dec 2026 18:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185293;
	bh=Zln/Jm6PruFbYvYyQhLGUREbmLZToECkUPdf0uYgOD0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=F8mkZGH3rF5XtfS1ABgrhXr/VG0aBr02XuhJ29Yn+vU8P4uxE5VlZrl2VUboHXMwx
	 JSjuhSxf5Z/BifspHoZaZeMYk4AtASM2A9fqfMmm8/2eyhd0Fwr24XKP6SUxXaU/pV
	 n+LSxp0Y2Yj3qulAJxu1lAgrp0aRRon+mb9AR8vO/xlNxuY164NBA+8rhCq6DlPafu
	 5Z8UbBcSQAosNTzU20m1quygCI87qJfan4kbRdFov/evztEBg+8PYD9uixU7yFxbJa
	 9Q3c2mKvdhMXQS9MQVrhouCV4QIkRBUmFBTPZ0+XPYQZCSAjHtqdBknQS6t3EfOJ4V
	 HcTltpQCNcVUg==
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 03/18] selftests/liveupdate: Build objects in $(OUTPUT)
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-4-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-4-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527473.320979.265135047851552710.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=636; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=9Wx2Y3FHq1blXvJ4F0SOoBfnizLAtsgFkllj/D832es=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt7+myA+5HU1YdiKERgmrpV4H5i7nTR8/Y4VF
 5nukbOU4geJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7e/gAKCRC7dyhM23N6
 3jbJD/0UvYVb+FHTZ8DXi/hXFXQz0HKnlTJBBfuZCVEVHuM+xhrF5SWghalRM45K6Go2S6liZZZ
 8I+HuXK+U+724/x1brfGnjZ3IWcTTbSe3RrTw8jUYmTVu4Qxtei+4lA066vvQw5jhc1Dw8dksE4
 IVi1dmFQuf0AnXNZyZ9m02bUfY6MdAABLC7jrDOFaKkZaDKrFrwhgA44y/+uTgMCBVD48q6fIEV
 Q9rsbgNBWqfOAKH8xE9zlzjReNKR6TvhJMnEAOoRYzmsOH1+UWcWgMEiKSCfA3q2EmqsD8N/MeR
 nh0mc58H/cZaPBAsiwVXl/dlnSThy8ahEljcRMTzOqOwbv+LKwEnenxQVyH5OQzIsdVxLk1jT+q
 enQIR0uG7mhZKPRzsMhwyXWvAnjXwo5CD/+OW4s/2/HTezqDs5jGoxrTY3pfa4b1mxdxLG8iZYj
 aPm53KkDCtO/96CbFUQQEZSqVXwzuP0hkTLfnunDlViJ2huSb1QIvWVn4R7omHe6YfbrTmxlNgr
 HTW52/d/2z3jG0PzyjVWL2rNFZ51QkLgcAJIb4nEukd4/tcsJl6EWWfrJo7gbIYLIyzE3hHH+6/
 kJURQuUaqTbcJ3UBI3QSLABjhr7Pwjo25W+G+bL/tMq2CfyD7LRLVr3sTtlozHQ4AAeVPFe92m+
 sM8qgXM62R113mg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:40 +0000, David Matlack <dmatlack@google.com> wrote:
> Build the objects of the test programs in $(OUTPUT), next to the
> programs, rather than in the source directory.
> 
> The programs depend on %.o, which is relative to the source directory,
> so make builds the objects there with its implicit rule even when
> building with O= or OUTPUT=. Make the programs depend on
> $(OUTPUT)/%.o instead, and add an explicit rule for it that also
> creates the object's directory, so that programs can live in
> subdirectories.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

