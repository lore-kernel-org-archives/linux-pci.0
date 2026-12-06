Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598698;
	b=Fpoy15wDuHGmCQmzvO4IRJjy0/yboidFLg35Gz5oQghwZ14v8+0dgmLCfqBSxjhbfJgI
	 fpgWOWn3YIwnWQJJaKZAix7PW4A7x6ZZlHHMxCUeqMfFVyscJVzaj1rJA1p3mjMAf+XQW
	 fhhDTH5ChZD5u1pgpZH9sx8eBzhhn4V9XfUhztT4dp0Q9NQfZ1GaLcCjmyNb1kcAxeIpj
	 m8O3f0txZpLsKeYl7Dfey8h+ApLXf1JEaLPkQWF3SYQC+m0aVrOXTpz/wcKT/P5UivHEF
	 6lWYboSeUdKOksK+Q9A7f49yJM/XjY80tXA3mpeTGH+pIlHIhtju4DePJ9NuzqY10eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598698;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GMOyH1oaDD3mBxfz1iljlT3OWvDc9dXxtFpmdxckEIc=;
	b=gUVge0OZZsbk2urfNA11+/drZbpo5NZ6fmPIkoY2+N3sp+qA9VmP4jzmay+ikeNYNKlA
	 wHAeDU1ZiYqRXNKE0EP08ScWjpCo2kqExCGbirqZDHKzqesbRZm9pX0EQdmSCXZeMSGoo
	 T76fd3pXgKpZEYQuK6RCge1zutiK+KAN2yHLtwS89Nrjzcl7rVkSPRtMv6jW8KrLMudBo
	 I7WCUTKwFZQg5JDhsx/mxOjIyBRq8y9eahiDLzGaO2d0hHCbXQ0p5xnJZ14qQmDMdCfeq
	 j8RhyOcd6ALgTpm/aYPck8Y9wsEEThF1YTYvsTgHmExWhb8h9BBS0GNvq0d/3XpTUUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OtSo2/Cx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574D4606A31F;
	Sun,  6 Dec 2026 23:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtSo2/Cx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B6E1F0092B;
	Sun,  6 Dec 2026 23:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598698;
	bh=GMOyH1oaDD3mBxfz1iljlT3OWvDc9dXxtFpmdxckEIc=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=OtSo2/CxhS1DE7sFurC00yYXw/lyKW5IyLZM+KslrNCUitBFkJ2bjBZMQpP/vRieU
	 /lOUUsmQ21XOfNdTBgsmFF1U8wUUqaLVdXSLixfNR0iLhbpFLEj/nGPJlpxntS6OQL
	 VUqQRJXLSHZXgk93lTZqLycQBxcKKdsskD55KJP4ouoirs0RjXFiqlfigTAoXl8s9D
	 3+9ziDa9X/DAEPw/QmSNToETridTlo1cYcCbN4n4HewixSXFccjHNrVX8OmxeNbbf0
	 psoRXaea/O6UMOCsvVKpYW7xfhTf9Ax+ZiMJitd+Kf929XYAhAvdFVp3f5CicAKLjV
	 vqsRPjfCwElWQ==
Date: Sun, 6 Dec 2026 17:11:36 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Narayana Murty N <nnmlinux@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>, sbhat@linux.ibm.com,
	harshpb@linux.ibm.com, gautam@linux.ibm.com,
	Nam Cao <namcao@linutronix.de>, Nilay Shroff <nilay@linux.ibm.com>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	"Rafael J . Wysocki" <rafael.j.wysocki@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Farhan Ali <alifm@linux.ibm.com>,
	Haoxiang Li <lihaoxiang@isrc.iscas.ac.cn>,
	Yuanhe Shu <xiangzao@linux.alibaba.com>,
	Vidya Sagar <vidyas@nvidia.com>, Hans Zhang <18255117159@163.com>,
	Miles Krause <mileskrause5200@gmail.com>,
	Randy Dunlap <rdunlap@infradead.org>, linuxppc-dev@lists.ozlabs.org,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] PCI/MSI: Allow opt-in domain teardown for pSeries
 RTAS
Message-ID: <20261206231136.GA1287832@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204164141.20530-4-nnmlinux@linux.ibm.com>

On Fri, Dec 04, 2026 at 10:11:42PM +0530, Narayana Murty N wrote:
> PCI per-device MSI domains normally remain in place after their
> MSI/MSI-X vectors are freed. This allows a later allocation to reuse
> the domain, but can leave firmware-managed MSI state out of sync with
> the device when the vectors are disabled and re-enabled across a reset
> or reconfiguration.
> 
> Commit daaa574aba6f ("powerpc/pseries/msi: Switch to
> msi_create_parent_irq_domain()") moved pSeries RTAS MSI release from
> the legacy msi_post_free() callback to the per-device domain's
> msi_ops->msi_teardown() callback. Freeing the vectors does not normally
> destroy that domain. Consequently, neither the firmware teardown nor a
> subsequent msi_ops->msi_prepare() is guaranteed to run across complete
> vector disable/re-enable cycles while the device remains present.
> 
> This series adds a PCI-specific, opt-in domain teardown policy and
> enables it for pSeries. For providers that request it, the domain is
> removed after normal MSI/MSI-X disable and on terminal allocation
> failure, so subsequent allocation creates a new domain and re-runs
> firmware preparation. The domain is retained during internal retry with
> fewer vectors attempts. Providers that do not opt in retain the
> existing behavior.
> 
> The issue was investigated while debugging missing MSI-X delivery,
> NVMe timeouts and subsequent EEH recovery in a pSeries guest with
> a physical NVMe device assigned through VFIO. With the series applied,
> testing on Linux 7.4.0-rc5+ in QEMU/KVM pSeries using direct KVM MSI-X
> completed NVMe initialization and an XFS filesystem mount. The QEMU
> MSI-X shadow changes used during these tests were held in the test
> configuration; the result should not be interpreted as an isolated
> kernel-only A/B comparison.
> 
> The first patch provides the opt-in PCI/MSI infrastructure. The second
> selects it for pSeries to match the RTAS resource lifetime to the MSI
> vector lifetime.
> 
> 
> Narayana Murty N (2):
>   PCI/MSI: Allow opt-in teardown of per-device MSI domains
>   powerpc/pseries/msi: Release RTAS MSI state on vector disable
> 
>  arch/powerpc/platforms/pseries/msi.c |  3 +-
>  drivers/pci/msi/api.c                |  2 ++
>  drivers/pci/msi/irqdomain.c          |  7 +++++
>  drivers/pci/msi/msi.c                | 36 ++++++++++++++++-------
>  drivers/pci/msi/msi.h                |  1 +
>  include/linux/msi.h                  |  4 +++
>  kernel/irq/msi.c                     | 43 ++++++++++++++++++++++++++--
>  7 files changed, 82 insertions(+), 14 deletions(-)

Thomas, let me know if you want me to take this (after your
review/ack).  Otherwise I assume you'll deal with it.
