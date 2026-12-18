Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615874;
	b=C7O2JkGSKsivx37TdS63cRzzSCpgkgNqjQxbvxpEtmq0Ksl+lfwSyIyGAzfvA1vqv/aN
	 QNENYv9NcRFkXFGnv9whMPNp+Wc1tXM0jIL2v5+jTrUXQlEddvm38T73FBx6IkNvHXTEI
	 iNkl3q1QNJrZtQZL15pdIkGFX9Jt32gclwm5unKjqTzahqpz9eGEtawopg31jwgZo0aww
	 +y06QsJVr9jldMyEdLF1GY0opibiqu0QkjPav6TBCPQ90JXjLSmkk1VYXWU4y9Vi5c/jF
	 j/wcLs33nQ3/TKU80JGZthfYdCHLBYkw3lTIArXhdODf1AOrCfDh4SIrKipXkykH+KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615874;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qRcRPuPt5vNul79qjteYfzRjBDjV6Qs5O8MARSkF6Ms=;
	b=Jp+izbE9xmrPfS/V5C/XI92N/ggyBHa+okpeAEkJ6y52G5tOavu3PRKOLnT7YweCEovJ
	 sztT+s39H4oKC3Xqn1PqOjL8nipK2SRWjRnM8tCOp2cYo62Bnjk6cBhSRTXekL8T8TutK
	 iN7IzI4SUhCBiUUlI6269uvSCacXt+1eKzXAowT/MNqpaoVp91Dt0mDSQeTCNNN378ogF
	 aKsgo6IsqAHJGSw2Lz88NO5GHcZVTAzm8GuwVDzVA2RdoFTdSPCVXJbmK0rDWHMLiQOzI
	 81T++DGhiWZs46+NnurJsGevivGeyxlFzcux+SuHNIuxAisL2bXenOWzSPuce4f2raw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/guVX8f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6069C606A681;
	Fri, 18 Dec 2026 17:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/guVX8f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE3FE1F000D9;
	Fri, 18 Dec 2026 17:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615874;
	bh=qRcRPuPt5vNul79qjteYfzRjBDjV6Qs5O8MARSkF6Ms=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=Q/guVX8fRQ8iv9Z4siSkDXchaKRUbRcA9twFt77T9Wy3LrvT3FVKo/H+W0I4yso04
	 IQwjwqQu/2nyhzoiHYo+GGrVh7lJYb/0s3LAahdk4NT7zw71quyr4mCJ5z+QO35mu/
	 MUNI/V8+kyJE8ORkCFlswDetpG7sOL7V01M+vs5zrNr2V42Ruo/9ytB0xfxuDVvF7T
	 3txIyTk3EXphxXOKsOmjt+og0dXVEnH494vftBfdzaFYhZGeFg9dFFgHKc6WSfS1PV
	 R8dC4xLGQb9pfXf0hW8+Mkrs0Pwlt6u67q9G5PF7gVQSf3KgusWP30cN7UW0zrPpuv
	 KswmNcHKxyLAQ==
Date: Fri, 18 Dec 2026 11:44:32 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>, linux-pci@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	Rama Krishna <rama.krishna@oss.qualcomm.com>,
	Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
	Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Subject: Re: [PATCH v5 1/3] dt-bindings: PCI: qcom,pcie-sa8255p: Document
 optional global interrupt
Message-ID: <20261218174432.GA2985654@bhelgaas>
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
In-Reply-To: <20261218-nord-pcie-fw-dt-v5-1-972d331ef5c5@oss.qualcomm.com>

On Fri, Dec 18, 2026 at 09:13:00PM +0530, Mrinmay Sarkar wrote:
> The SA8255P PCIe controller provides a global interrupt for reporting
> PCIe safety errors, in addition to the eight MSI interrupts.

What is a PCIe safety error?  If it's related to a PCIe spec concept,
please include the term used in the PCIe spec.  It not, describe it as
something SA8255P-specific.
