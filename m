Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620202;
	b=dSm/I1UIMXACP3geNuydGhOcfDrusJTf/O6kWDubD7+ZTlvnDq5q5paipNR9dluK1iFL
	 dEDOdn0z/GERVqg243C83aWqkZ9OVLljiGbjmazXN/EQELNgv5aFFcXfCN2YCjLx3Vfky
	 9iAzIgRqFtbyyHuhycLN/YDFpa92FkOsoUtmvykj1WqqcIXDXZ70lctF2H5/KJ9U7gexU
	 ByH9Jw8RhtdUpbWP6hjoaxMu0vLHiwG5jEd4wNKbd6iWvqigl2jwwZU2kXy1DJDMo1CRb
	 yV9OME6ux5dIIFIxyiHk5AdG4ESh8WbltP+Iju5+oRMQ0JDTVOK4Xv/orbjWchS3DGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620202;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zLG2p7uZLUBPuksvVtVcvvf7fVrAtQxl+sYQZXQTrro=;
	b=2F+gLfGVqwVnfJElcQDMGC05rjZziqS8dbLYx5hzcjbvv6NE/3sl66DDOBMrWUEvJNcB
	 Y/ZFN1drmxe0JAGmf7jhTBWPmlR/TUQ2CD71M8OgYBXd5cw1L9gHlvQ6UEHxciedEeywE
	 kDIWyYhx4L8qYtQBk/FdlL0YjTYeHV4u55QAkeNXHQjVMvTjMAkQGtF1/f0c3v6C1e71l
	 9XuJcxcWP4PJCVcaZ8mybmWfedQlnu49UTl3XqsU0Cjm1QwIV6kRdGJ79cpoTmkVCJnin
	 0jzsq/BY7m+DdFOpe8+UDnrPZQbXvKgISOmtdob/vJB4/ViDDGJPsDtV+2VGTazm8hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfUL+gO9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD8D606A68A;
	Fri, 18 Dec 2026 18:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfUL+gO9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20F7F1F000DD;
	Fri, 18 Dec 2026 18:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620202;
	bh=zLG2p7uZLUBPuksvVtVcvvf7fVrAtQxl+sYQZXQTrro=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=AfUL+gO9fMVgf6arHI9iza8DLHmI0FjJO7FKT7VKyIWtU6vpFgwWj4M0GFFIRdF6B
	 QrFuk2hp5W7XR48R5WtLRtDZUe729WTs3CbCNICwyRV7zw1mUnQI364J+2RCpFXsr+
	 jKH05+QWpCWlYEB0cWPcMB5Rv+ZTvZZQhU0aiJcHITp5pAiIJq3hjnRzvdDWvyWdzN
	 duycfBxQRo2DHdWJGOZLD1JdRKoqB3ggmSvh9lHBsIwnzZIQR8X+OMBGhb8ZqN7YnR
	 SCVR9SxL83P71aOIij46IS2LHAcTepwGTj+3leEyBDZCWipRIYV8FERSZkhkiZydqb
	 TzBoLHjpmR3cg==
Date: Fri, 18 Dec 2026 12:56:41 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: qcom: Skip ASPM enablement walk on resume
Message-ID: <20261218185641.GA3012904@bhelgaas>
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
In-Reply-To: <20261218013123.GA2854262@bhelgaas>

On Thu, Dec 17, 2026 at 07:31:23PM -0600, Bjorn Helgaas wrote:
> On Thu, Dec 17, 2026 at 10:40:43AM +0530, Krishna Chaitanya Chundru wrote:
> > On 12/17/2026 4:51 AM, Bjorn Helgaas wrote:
> > > On Thu, Nov 26, 2026 at 11:14:34AM +0530, Krishna Chaitanya Chundru wrote:
> > >> qcom_pcie_host_post_init_2_7_0() walks the bus and calls
> > >> pci_set_power_state(D0) and pci_enable_link_state() on every downstream
> > >> device. It runs from pp->ops->post_init(), which dw_pcie_resume_noirq()
> > >> invokes on the resume path in addition to the initial host init.
> > >>
> > >> On resume, the PCI core has not yet restored the downstream devices
> > >> saved config space, so the config accesses performed by the walk fail.
> > >> With a PCIe switch in the topology this is easily hit, producing errors
> > >> such as:
> ...

> > >> The walk is also redundant on resume: the ASPM link state is restored by
> > >> the PCI core as part of the config space save/restore. Skip the walk when
> > >> the controller is resuming, which is the case while pci->suspended is
> > >> still set at post_init() time.

I propose amending this to:

  When the host controller resumes, downstream PCI devices have not
  yet been resumed and may not even be powered up, so accesses to them
  are likely to fail with errors such as:

    ...

  The walk is also redundant on resume because pci_restore_state()
  restores PCI_EXP_LNKCTL and calls pci_restore_aspm_l1ss_state() to
  restore L1 PM Substates as each device resumes.

  Skip the walk while pci->suspended is set, as dw_pcie_resume_noirq()
  keeps it set until after post_init() runs.
