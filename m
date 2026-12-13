Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185300;
	b=SD/I9ciee3PEYqSVFKlowzRMiY5JQ45Lo6Hife3tgkMaf845Qg13i1wZSYcDMHBkiLxp
	 4r1QANl5OWXnOWsVdu/7MyeUSppbMd+ZNAZOKg8f6YNcUexMmWkQzG1uTJGm8gQbtmYUQ
	 4L5AoDaQISNnJrmhsfBz7DQtg9OMWFLd3CPUv15XokFpRb3g3iEPIZkgh2IyrsbQEZfOE
	 FImGVY7AVIVPJW8zDhq2S/nyw99Cm7TIDqnv32NPAOnzlImfbTUIwLBptI3edy3+Sf2Ie
	 SeFF6XedfHXy/Qa6ZEXRmJVrY83XPvcBA3iln86szCjfJHuf7riBi0asTzDfyFtcjgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185300;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cCIS4lrXTT2QB//Zz283Ho8Xi4t2pboB3B8/PAvjACo=;
	b=5AhfwKioOOuYR397iOCSRrKt9Nd1d01Lsf0nqCKBTiVPyD1Ew8/KavLprbKaFVZhmGSL
	 S5fp1TFGzdKA6OwV/bqEvs8ROZYk2r+EQs4Mpy09+7SyhKHXyZD1N+erg4HySG1Rz165G
	 QalknvZLGzMe6RVj3WZKPJsb+fj9dLRkOLInsSat805lYdJJvNxr2Q+AmZ9W+qXfEdwIi
	 hTCIaJihVPBB1unq6/jwjbERD4EHQR46SA87dNX4OQfi3fMW+0sJ5S6cLIPrj7SL3zQVo
	 dRLz+nVfLgFEFgyAylSYVWeBMCY4V9gIP5ts7PEQ8V6CyFrmqhtMlzlJFhIhG2Y2QYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ti1hzDyT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53310606A6AD;
	Sun, 13 Dec 2026 18:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ti1hzDyT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9347D1F00936;
	Sun, 13 Dec 2026 18:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185300;
	bh=cCIS4lrXTT2QB//Zz283Ho8Xi4t2pboB3B8/PAvjACo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ti1hzDyTkr9R2dFW6qSW31Lc4waVs94WCefMM/OoikWCes4nZ1jE1G86GtXplqoRD
	 hZKqJJ3vNaCg0oHxFw2ab3cqqH5TjVwpfR9iCHq4+noZil7OK88nyB9ngEtlrp9DG/
	 qCPxTAVmLYYGhGaE8UY13MhJ+Jl7hxiZVJVDEJYvCxaR2amOiB9QFq0lRW3aKpIv9h
	 3AuFEiid220bgo4nHaXy8C4cvqbPMXgoKnOXYWpvxJ4nZg2CWkw0IgoC7codhxpn1E
	 +BSijt6ukCNEFXOWCCM81e0UKIPTqhxsQWVhL+0/NRERE2VUctJWzw5jfk3uzV2OeB
	 53JuNJEaZ5vHg==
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
Subject: Re: [PATCH 07/18] selftests/liveupdate: Support kernel modules in
 vmtest.sh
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
In-Reply-To: <20261202003955.3607156-8-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-8-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527475.320979.7908088563585361013.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=548; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=ZnYvP3m41uZrZGizc6M1eywXxRrKfbQ0u7aFHgj1LJ4=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8AfkigpKiHBY7fARitnkiYftDCzUU6FzXFe
 eM4WRLkGO6JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAAAKCRC7dyhM23N6
 3qYyEACa5MZB4G54WknQfp0GUGYgid7yJJANLSDrilRo0N3RYR9Jw2GuzHPcp7zo4cALF9PcHgs
 BDmWgZsAQo3heia5zCsnn1sZFKyej2DlES5pK/BMbS77q8oJiWT93b3FaBxaYwT4kZRbR/I9JsP
 STf2TI7OSBMRqC/M1GKzH+qa58sZyS3fFcBJq2P/Xxv7fm7daxBPEcz2fUnE9yFqhD9c0P2fAvJ
 cqTGCONIXxF9iyqSHVW0CrHyOv3g/en1CHMoB+Rd0EEqpaH8nwv6WhH0Wt7hudQug6LwUYKrdIH
 YE5RvmDplpAuQb9voAzKm4cQkrFW0bRaAZ8mGPnM/bCyQr49nsRj7QJqyoQbXWEhFODL1zmbh2U
 CYsn5Wed302/k8SPKDE7CekFbqsbILwKnAsfV9NZZC7aWUCfq4xV9/1c/ydUsDl1WCRf1rQOefV
 iVMUGnFngR5pqO3EmyKjRcUSL3OHPEPdXF5rkhI6YQpjAb7muxRvtHqAdTceYWGVbFoyzormRny
 USh2ozzWOKEWKwTPClgTI+EwmkP+yLD1b0LZNYOtItIzjIvrBcw6xoGz1CasltJitJgDseyKIfd
 vr82bYWyiySdvqHmXISF/DLn0gx1Rchti/+GOV79qmlWx1Wd8OcdmTKdYM1zTJHZ8FvHynNrIH5
 64pGqlOrjsKlmTQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> Add TEST_MODULES to vmtest.sh test definitions. vmtest.sh builds the
> modules in the Makefile's TEST_GEN_MODS_DIR against the test kernel,
> and places the listed modules at the root of both kernels' initrds,
> where the test binary can load them.
> 
> The modules are built with MO= so that their build output goes into the
> workspace rather than the source tree. The kernel's own modules are
> built too, since external modules need Module.symvers.

Oh, I see why patch 1 is needed, let's just keep it in this series.

-- 
Pasha

