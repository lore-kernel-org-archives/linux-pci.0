Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107036;
	b=UOUQrKXm6oagVm2KAT/1LqsIrYVDy8KXxCZ8hX9fHZSD8+kxs+2txFjA1rzMdZXH2Syg
	 sFf4c2LZFfrJcoj01BVDZ7Yct5lR3jR8sMerJ8YCKePBEucXofXUCP0Y1Cf5YsYzRGiOC
	 zNzrKNDq58VmDDqD5QGO4j0PodF/tlfBmTh5Fs+XV88WL1kPGmJ6btcpjJRoqiqt76Kq5
	 crR1losOujpp0svJeoR2R2gyTUtthZ/xonr/9G0pvJXmLxC3/i9nNvvUgFCnQpRahCqF0
	 CnHT0ijJqB8My5Lw4I7Gk+T6c0fC2jXW85wARZKcqPyy6cbmeFTU8/UnOnqP2YAVGNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107036;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ALUJPSU58HzYhcmJJq866ZFb6rmZ3we+02h3WOxPBcg=;
	b=LpociZ8qZGxSENrdH3WSER89b+FMcuNdG4nlmHPPC4h/xzeqv5ubqCCoJp6gnT+tF60F
	 EOuERGSi1OHmhFSOwwfaPUAGxabya1spVa6HJlgQD2KpzN8q/9PzLmQuJkZQm+jyen3Gl
	 lELk8mVnziUWqehiqN7gVPQ/gUYXgRU4KlUrdhc8z9Xql/yIkrLE6vaDdeSUGVrAJ6SfG
	 RCbwV3pCOQkUsf/WI644FJYzRNWmxsI0153CG10WfhfoZFbC09JOvqmO9TD3DQ/Ettq6D
	 xIbGnVVwDZIhVsYlkNH1TVQt9Bn9K8ZOZXWc0wqJM7ti7BwgoSsqEAVLSRRKNteiPgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3Hd21qI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52C2606A327;
	Thu, 24 Dec 2026 10:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3Hd21qI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AF9F1F000DA;
	Thu, 24 Dec 2026 10:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107036;
	bh=ALUJPSU58HzYhcmJJq866ZFb6rmZ3we+02h3WOxPBcg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f3Hd21qIXTo+RZzHkGym/WVEVUCdyUBibqMNpyxcnvipUj92SkOFw3Vc9aSa0ZKDU
	 X8AOCCG1GOB1hur2ae3Pmrg+Z7deX8D5BjiCWCabMc2UuOhjPjIjV/DeVrU7mVQY8h
	 TK0hKCX1jRMup8PK0iQ121rFIH6YPnZLdm9LMkIw2EawF5BPKqxkRTLzjwvEtDPk2p
	 PJa7Ev7aiL96ATf2ruaTqtLGGQGfikAGQvXj3mAh9eMxBdg0mBE7+ce7q3ku4aXfeb
	 UKh891+HIV7KK6kkfcD9UnuvUeB5Xs5NxzOhchEtN7iB/Ef5eFEzcCGXxB6nCv8TTx
	 oy7CcxZvfokHA==
Date: Thu, 24 Dec 2026 11:10:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Han Gao <gaohan@iscas.ac.cn>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Chao Wei <chao.wei@sophgo.com>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Richard Cochran <richardcochran@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, Icenowy Zheng <uwu@icenowy.me>, 
	Yao Zi <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH 09/12] dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id
Message-ID: <20261224-sloppy-stoat-of-joy-8d669b@quoll>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-9-f0466c2bda53@iscas.ac.cn>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-sg2042-pisces-v1-9-f0466c2bda53@iscas.ac.cn>

On Wed, Dec 16, 2026 at 08:45:42PM +0800, Han Gao wrote:
> Allow each SG2042 PCIe host controller to specify its local NUMA node.
> 
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> index ab482488b0475368cd85b86698d6f82d94eea8c0..8259d46e836ebb30227ed02e98b38d08200c9655 100644
> --- a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> +++ b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> @@ -34,6 +34,10 @@ properties:
>  
>    msi-parent: true
>  
> +  numa-node-id:

: true

You do not need to redefine standard properties.

Best regards,
Krzysztof

