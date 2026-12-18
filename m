Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612355;
	b=ZyHXIGYfHsetaWV5aB2OzGzD9vTpmBYYPJ4T/tzvlJTOSKTU/tk6ikuSr+/hHhnttpys
	 g6VzFnD8M7B0Dx56k+OxbUynBFM8y0MY9pMJ56nQOORKRM2O9QICpLkIl9vtRyDENb4H/
	 K16JTmwJfQZFGpuihQQ5T2vPw7I8Si3QO9iRxEg0+962kMSFbL6RnfekuUUfCRqmz3hRZ
	 LvmuIRBmj3B/7oapCpK0Qh7ue4PYWAYHnJhLgCyR5wt+QRyaz93lczM7m/BGySLgUdIs+
	 ufG/owui7az+5uTNjImnQv9BgyZnOyh6N8bAwa+0INW2fY101IqxibzTSDLL5HTAiJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612355;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8Lh+qsVbh57j+idgu+2Mer2YLep5Z2rQWVJmNY+IRZs=;
	b=byef935R0fM9QNRx491rSaVN/Ci0Jgjbip+Ionda1iX5Oikmb/btw+iPovfdLqKrWB2b
	 fFqFQTBffu0UTTmOZDLQ+AKURTNnjumz6w6oplIGPXsXvMAUKRlm2SIHnsyeOYk5zfg7N
	 Ao3Bxk6L2OfRsrAo111+nhmraNcrSx5zh3enDUcagMavWywDOZSw7JwNrD19peLaZwwvz
	 3/a1DS8JflaQ4/JbPUnUrU9odup3PSKuraa2e9u43gYwmTcs3IBHXD7vOdSVR7bOhzyjM
	 tl33dkPzu55EYZ2jkIFl8xfIhuMJUpnvcpV7o5Z+qN+XRWWuAYVYDc7FEkK7FhP3s5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7JHooxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4416606A331;
	Fri, 18 Dec 2026 16:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7JHooxc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075151F000DB;
	Fri, 18 Dec 2026 16:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612355;
	bh=8Lh+qsVbh57j+idgu+2Mer2YLep5Z2rQWVJmNY+IRZs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=C7JHooxcmXRgUdbBMAflot11kGOyRXy2j9cVPBqQPmQUDq4NkoxxrCcCoQ2cOOHuF
	 J80t6AcIzsvKS5i0lE90XTDz4MwWpbO+d65/Zlkx7wfja4jEQZfzlznp65tX5VhQCL
	 G9rnlmr6zf9vvl5ktHnxUWNOEUTXwxGcl2O/6RCcYmSZAUm/2Q1K3GwR8K91MDsgaa
	 gG/SS51jUbBsthZbYdPGx2XNYeo6TTCrga1R9FK5bk8Cvf+atuUky5fYlKEGnSxd+P
	 RxAyQ47Cn53IV0N1OF2syyktGiBlhXT4Ue5vr7EIiEAjeuDnCWVZzNVCZcPHRT+CzE
	 IDcegkTCgIH1w==
Date: Fri, 18 Dec 2026 16:45:47 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Wei Huang <wei.huang2@amd.com>
Cc: <dmaengine@vger.kernel.org>, <vkoul@kernel.org>, <Frank.Li@kernel.org>,
 <shuah@kernel.org>, <nathan.lynch@amd.com>, <mario.limonciello@amd.com>,
 <Stephen.Bates@amd.com>, <tycho@kernel.org>,
 <suravee.suthikulpanit@amd.com>, <rientjes@google.com>,
 <John.Kariuki@amd.com>, <weixugc@google.com>, <bhelgaas@google.com>,
 <Shyam.Iyer@dell.com>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-pci@vger.kernel.org>
Subject: Re: [PATCH v1 04/44] dmaengine: sdxi: encode admin descriptors
Message-ID: <20261218164547.36703baa@jic23-hlaptop>
In-Reply-To: <20261119202321.1734355-5-wei.huang2@amd.com>
References: <20261119202321.1734355-1-wei.huang2@amd.com>
	<20261119202321.1734355-5-wei.huang2@amd.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 19 Nov 2026 14:22:40 -0600
Wei Huang <wei.huang2@amd.com> wrote:

> Extend the existing descriptor helpers with key-range synchronization,
> along with new AKey and RKey update operations. Also introduce a
> descriptor discovery helper based on SDXI 1.1 Spec. For each layout
> and validation path, add independent packing-based kunit tests.

As done in the earlier series I'd split introduction of feature
from the kunit tests. So two patches for this one.

Those with limited time are more likely to review code than
tests so don't put them off reading it ;)

> 
> Co-developed-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Nathan Lynch <nathan.lynch@amd.com>
> Signed-off-by: Wei Huang <wei.huang2@amd.com>
