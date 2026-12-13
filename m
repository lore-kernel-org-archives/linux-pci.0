Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185291;
	b=D/lCn+Ev9LsH5cLwEP0VodnqafhxbFkr9JoT2NNozjkAke7DN3RR1lK6LJu25/m4q+OG
	 echFCPgpgw2EoPGsi5zhyKmCHxWOCQL+k7CJAxfWCKznm7xhxtp9k8PqOJ5OWnAGVvBc+
	 n2+NkHm7vpNYIQhSlmC6BA0M+V1iJuDw+keg5HFEGgEbAUo9tAvgJcD3eNWHvXfYZm2ck
	 FL8lgWky185T6TKmqt+LwMz0pzAR57QWXBSXLWSVhnaNIQ+oY+ZoEpYxIL7e69WSI5UDb
	 KObG9KRGYJei/FopIEGnjAfMGjwkYLABk/HayejbR8bNCUI5q05BEvbj0D8D7IXyLEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185291;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Btq743UWFTGkoQImqdCm+z4e4FbtwEbQPAvrCdZ+5Vw=;
	b=GtsS/R04bAjE+ODmwtqWH8QhJ+EDUd7SxJbu6OOeq6c9yYuyN7qz6Alp59hYs0bDCVjx
	 DvfSrivj1VnnXPkAbJN/Rdx8Q1tbmgjVmZIJO5j8orU4B2rUoTJnUTRXnDrmRWLBuLjo1
	 46pBjj5YCIK8Mks31rU6VtiZDA8gyFVMrS+rYBn0QSTnugmgnbKc/b0ra1TjRA+wTXUy0
	 bzxT5esHFxm8S26QCoXYfwe2opGOFCy0Ms5HlZnZXwJi3yHpEop1FyE7myXMmfhdW5TEL
	 k8VrllXb0e8TBeyoCGEdFPzSf6XTmbISZlFRCJar0b2EIbYOwJutTxZ7lNgAsWh2FQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMrOWkW2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51133606A687;
	Sun, 13 Dec 2026 18:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMrOWkW2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91A151F0156B;
	Sun, 13 Dec 2026 18:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185291;
	bh=Btq743UWFTGkoQImqdCm+z4e4FbtwEbQPAvrCdZ+5Vw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=GMrOWkW2yogyzbGdkOqrAl6I1dNHRXoroLlVwKEwZFVeqL0SzdxwuGBTmD/h1rbgC
	 cXYc56oJBpA9lSFKHk1ZbhegJRXp+d44VyrRnDlmId40b5EKh58HC5MF3tIRgvDydO
	 4lfo8PMdJRHpp4TdJIIFlYPfsbd/LTMwPQb3RhHEpP18jKRbhaKNC6PSiP7cy8G19d
	 41PJLMND4ORIGavUusKVq0F0dyoo5kJ/hPg3a7eAgOoRPAWe1Vhfm43W28R81y6ZX2
	 mJVlB3uyh7WEFyfgERBJb43tq9QMegw8T214ogR7Dr/5l2s4vP2AiugZDTkogJNJ+V
	 AVa39QUFNAkXg==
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
Subject: Re: [PATCH 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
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
In-Reply-To: <20261202003955.3607156-3-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-3-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527472.320979.12527136119136082689.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=455; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=P+Za6Q94nlFCecDPXWaFQB3DP0K3CpxGzLlWGypsOWI=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt7+ph3lg+zxtWA41CRvs6JKo9PDg24kPQxJO
 QBCp8xSBjiJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7e/gAKCRC7dyhM23N6
 3idFD/9R22O0ENFAuxfPbMam66rUXz9AnN3mQ1tmek4/XpbJxY/33UcB4GNu0nZhztIQ5GlTL/I
 m9sovPUudQh9JxHLaNcF3VVP/ujbpvwnYfFed1J68gk7YNhB4UFyevCUa+tf/gw4DlfGSGyeEIf
 bcbn/OVfBVCciBWVa/c/fwu3Wvrwjt9jSKRMs8c/4UccHyvO1hPYNSiR+Awj60TvSlBrw8La1Aj
 eDtmdCash5z7uxv3o88MDTXGyoP/b9VEuKY/T6WJrseYbUpYAOnSMeQM2dsG6EPxKM9fxyuNmEE
 3AXAoxIMqyx3XrLx/VVz32DORGdYjVOZ/cjcLECYfm4VxQ8UmEnSaEQI6++l8dKMbPsRGsxSw2s
 uHG0+D1h7aFbGMFhLGdgdbJk9MrZW6+cC1v4ZWUy2skyZgDOSElwv3vz6YX410db81EggghqnAn
 HMyK/sth4YVkvQYg/QdVtLDJW+eSU3Cmpz2vugTm6OPHyYOdibDoQI3EHn5HReVD2AP5ztVCi2o
 o/TFS1qjCHbnH5Rsnc4fMcIIG6vVrU0QmoYdQE/LpQLbRc8wT374uo+aO+G/q33IKIiqwJuIaDD
 hVjCg3FIMyf+VRJ/fFo2fgIyzXyfBHgEqp6FHrYYGyB6LLhWBhB1PknQyVf8WQVXosehCV3NsML
 n72AniH/x4XRY6w==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:39 +0000, David Matlack <dmatlack@google.com> wrote:
> Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
> run-vmtests.sh reports it as skipped rather than passed.
> 
> skip() exits with KSFT_SKIP, but the EXIT trap then calls
> ktap_finished(), which exits with KSFT_PASS since every planned test
> either passed or was skipped.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

