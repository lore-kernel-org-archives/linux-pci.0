Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185313;
	b=egsENkFHiR84PYzQ0E5OPjWYiFWJsAMlhRsj932NCjodKe5mowrAZyemy5oqE5pxO91f
	 440Hilm4jHLbZvgT2SZa0yMnrnvF+0xOWQ7dpA6MkNm6Angf4z7wLNdejO1kWo6qAGsun
	 83FhYW+RS7hM80DyNFgglJROaBQBtzru19JUD7YjnGfEOhvB/iCdF/JrICU5l5i0VucY4
	 Vr9djVJlsUN22czjc+5TOOAbodc3liA3UuUnoebUnsHH/dMPZdISPTuLhQvUMEdZCA7RK
	 XWDzbafS8IUlHEBUoRiKw5AOPu0ylPlxULzpSWnS659h0ldq2n1bqvR6jigCLqJkVCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185313;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eKjWfMVwErq+CWv+uOhtq9PhZudeKWbZsA1Tih0JGZg=;
	b=yhOauIMXfTdpu5d0T/fgaKYvo3F2hOAnNdexA7F4gCDglMyWaHK6JrfhQYFT1ZRzANX9
	 x3FL4FEdiH6tFPVWlSGNtVHeeh+hn1kocXY+RxNO3Kq5zeMw6hWDXUbLt5ywyZaZQVd9P
	 IaymfymtLODcSoBbWccfY5U91wwQ8SiDtgxz8xPq82+yrjWVAdWjmH8JZ+1L4BxWQK2cg
	 8RBgEYtaQxrqidz3XzBFFnPnYdj6tRAZ6lP3A3Zo7Ka68kMtxwyAJ4lkgsCHdINhID8Ke
	 dlouKpG5TTMhk9fwlSh3yn/gObwi2mfJQjDGRDIKllESfZ8j2HjAnrKTNzMb9sqO21A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg1x2JDJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205C6606A32E;
	Sun, 13 Dec 2026 18:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg1x2JDJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FD881F00936;
	Sun, 13 Dec 2026 18:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185312;
	bh=eKjWfMVwErq+CWv+uOhtq9PhZudeKWbZsA1Tih0JGZg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kg1x2JDJOBspph10XhtHo7pMPjLPZAZagQifcGEioKFtqfGFxaO2P6RedMmpMRsUC
	 MYSQ0mI8kXTfHYodn7II4WELes2zetGU78+5p0ChpLkC6B3+D5UwekA9/5ZQY8M7Nf
	 /zyfZjxDsrw1R4pSK33ZZZ4A1UWnmmrSnQc219/ZiI+784ZwhP8pL0G0jxMmro4f1E
	 oG7DTk4ifUEjau23R6GOllAyZLwpQkHYoP392PLJw3Q+LOPfo0SFqt+8bWbmNQhLZG
	 nKtGbYaSmsMGqgtVS7rfKjL9wAwgyGg7bcDXMztoTxOFodTTLS9p4t0PAs7W5PVC3D
	 VBiG69efnJouw==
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
Subject: Re: [PATCH 14/18] selftests/liveupdate: pci: Add a test with an
 endpoint below a switch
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
In-Reply-To: <20261202003955.3607156-15-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-15-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527481.320979.17136994961268769105.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=566; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=V5fdaIUJjxGbkvfpz7d8Qlf8unY+M6FvWy+4bIljycM=;
 b=owEBbAKT/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8DdxDVEML3q4wbeCxHSE1JxDvlu6HdbbGAn
 Amyb+S+V8+JAjIEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAwAKCRC7dyhM23N6
 3imBD/YhFRBypt2YZGk8iela/+h+9nTa1rgEFNASBYrGglQH56grleu4omFJqF9nBTWDk2sK9Dg
 0BVjXsJ0IFI0VA/I+bxFNzYjFjb7vzQgYLbodJeKQvlrVkb19umHdbiA5UsWNWGCt8Wd7K6utTv
 CSAAHZIoG9raOWzS/neQ4KjDu34E4em97THSrgLwpsEg3WWUfFPx3T1DrhTe3U656FDCsefFN+C
 CdkyPQGvMg2eKTi4GF58Y7RS2xNDEAmPRqXJSdCoex5XyB0h+8UU3cKzVTy2UZGd8khj7qaCham
 RWyzXu8Kd/zVNsCbkbPTFIhr7gWZS/EOE2OfFOsn8qveWmso4D9I4LwEV7ElIIEhDC4eGF4WdaZ
 IJa63XX9iPu4LNcU2Kwm0GRV0Gya2cKjaaUWgnBEMSm8+wws9LnWDwNKZFP2uMgl8RtaGLcq+i8
 /0KC+O4+mVqGiwxHqTyaZypbmQezeWM9rZQWYe/3x651KzMDLv6nG+nEzntFQ03VqGw+iYK0hiC
 NsVAT1du6CmRF0VpcilxAIEDVE48bUGH9fHSohF4EUeVvfyJl3YdHE+JMOsFM0jkzkRKmGhBsyw
 GIxWbpp89dSXPk9IDpWXMmIyEzabR2PpULrxucyr3lQIgPETEj3ni90Uq4jOtsqstPw8sh001vV
 sesDkyLhxTn8e
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:51 +0000, David Matlack <dmatlack@google.com> wrote:
> Add a PCI Live Update test that preserves an endpoint below a PCIe
> switch, next to a control endpoint below another downstream port of the
> same switch. The root port and the switch's upstream port are shared
> between the preserved and the control endpoint, and so must be
> preserved.
> 
> Add pci_switch to build switches, and pci_topology_switch for this
> topology, which later tests reuse.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

