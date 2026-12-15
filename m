Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379187;
	b=W4Z2A24DOFqLdaVJQSksBF2XMQ8nhiCMTp5g+XkHN2vJ/llW/dSwU7QYl3IzCb5QrCT3
	 2Vkn558y+8ZEcd0cYHQTP6m4ryOmQihpeJT5gfBtJ1I+zFF2UUvvLoQP3Wjz5wHGmFYM3
	 j7nnO+7KG23ea3dmpFoZdVzyYtzOFCaCp+pX3Ngxaz8vjqGloILxf0FN9SUhKTFJB8bHm
	 o6kazq1nQ/BGpZ363hndNNq4NNP8aj5X7b9Mwn7nWqWYEhvbbuZOuX9eqWs5kQNRnQQEm
	 1P/MF+NfQrfdA1KNc+3Bm6ZnfDbCjtkify5rgKd1Hx3LzdKH5/D+S315I98EdWm1R3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379187;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vqnJ560tfDZWpg9ZE1YUnQS6gFrydU0b2u58dcLHoyY=;
	b=cZi2ABMWCK9qGHt0pWEFp6euM7LeBJ3t8sQxPWKPlrw+JDgIcdCI2ZXHXsKbCEbaJhTh
	 YqnLCgr0Pw4HMhyAJbRpCDo+PQTUwFGFndv7VF6qZWpHT2o8VywnfIHn342yBnkdGW260
	 eDf0erHjTY/5eeckYPexF4Jv1MGFvIe23aUVE+VgkAvjC60u02VlkJvHGxMYshmYlkChL
	 3ErF31TdfC50AkvSihuioSF8dW79TfW4jxWtphUwWVRWmmTlMvC4JHEW/aD2zfzOgX0pc
	 Dk91+IXiF1h+65iX+LsKUgsE1IvpYg4XWgyXYlWtHvSou2xKxH9XTC/zedpqKldHAvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxuvEdK2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E0E606A332;
	Tue, 15 Dec 2026 23:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxuvEdK2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49C081F01564;
	Tue, 15 Dec 2026 23:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379186;
	bh=vqnJ560tfDZWpg9ZE1YUnQS6gFrydU0b2u58dcLHoyY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QxuvEdK2HYbcKyqBbq3iXDNSvQZXM6C/WmArgcw9s5fkjJ1sEUTeTD4UGwMhrRZ9O
	 BuZo5o9Bl8Hhs+8m9ZHtswKcQYNM5j4qpwvoqTAev5jHkU9vj2ikC+GchUU9WBihe/
	 mWpIlESjj1IwktGLwgY3QGrHv4aQhRUU+r7ZAvWM2gQ82WSUUiJMpRMur/xrbjHHi2
	 x1O0DkROjQwykp82CBrWilp25gEz9dyLDVRNDr3wq1PKzeB2DEwRzXqvy33cG5zcmg
	 1L7Ix2DXZqoLqSxqoTKFp3HEgZerkCr+D1avhrfsST9qJGOWVEKJPxLrNd/pRmmUMj
	 HHdtdaTC6pFhg==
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
Subject: Re: [PATCH v2 07/18] selftests/liveupdate: Support kernel modules
 in vmtest.sh
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
 liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Jordan Richards <jordanrichards@google.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <tatashin@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>
In-Reply-To: <20261214182938.3188494-8-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-8-dmatlack@google.com>
Date: Tue, 15 Dec 2026 18:59:32 -0500
Message-Id: <179737917283.3358903.1998699569059842648.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=623; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=pSYTrxtv1HokuDrymNVkMKJq5SwzHPyAOIv+mxWx6S0=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrIdRqOR79TQckNzVE2N5e9yOgo6pc731bQReys
 0YhXPSmYeGJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayHUagAKCRC7dyhM23N6
 3ro/EACnioUxbFSdlK94w+VCEbKix82dS/2x23wNImhLs8MBB1DnJo24RKVm/Sq5gEMb2Mlfm1G
 x+ebpWlqU+3HfKEo7QHGCXVOnEMwG/UdIr6P052HXon0MMUWi9sVui3w6ufimP7Dw0968yWF18N
 YUmvaif00Z4AS5iSt4uGtOaG6lklNyglpAGv8hcWzln/CrV9VnuFK3j5yTve2HtgmAd5GSYy0Ql
 SWZcIe77H6n3SautY7p8b8g351vaeSbVGH0ulf8YLFlPNX8tkfz1t3bd09fEqhTms2+zdiHsBI2
 yiTxgF3vWxRAQbnwZI5ZVgYRoRZgbHT3/wMFWWsdce5dVQt5E17evrZhWgOHw9u5Y8I+40UydEJ
 lIGsIyItjEwwito4XkDZp4BDVKC0EHrRmug1wk02jZqzOUxyqhJYnv/P8ZDjytG5Wo1a2Z5EvOy
 SqEkT7XngyfhWGvy+IvUq2moHSv0KA4dAJEisMpECerzJC3c2MAUBCpUx8P4ZRUSZl2qqRR0cR1
 pLms95hzFeAFrHNievQ4Xx1ssOZLF8aKIT65dX/RDAH1mNUGkbJXuDhPIkFmuvWN8bK2cn55wh9
 ehVCFoVkqhlLxFmCaCVsYuNcUZKDhlMIxp95HyDVnNeGStGxStU+SKpzVJQeLynGiky8deWErgS
 Pbiq5WN/X5zLo1A==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 14 Dec 2026 18:29:26 +0000, David Matlack <dmatlack@google.com> wrote:
> Add TEST_MODULES to vmtest.sh test definitions. vmtest.sh builds the
> modules in the Makefile's TEST_GEN_MODS_DIR against the test kernel,
> and places the listed modules at the root of both kernels' initrds,
> where the test binary can load them.
> 
> The modules are built with MO= so that their build output goes into the
> workspace rather than the source tree. The kernel's own modules are
> built too, since external modules need Module.symvers.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

