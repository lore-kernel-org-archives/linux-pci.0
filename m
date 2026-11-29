Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959839;
	b=YunRULX4+LJV8FG2K81wP5TxQ+6ETaEuxin5mXA2Jtj+yWqx3OciYAG9dJmShztZWXRw
	 62pOK63QDuQpqgm9/7CtRS4Bzmyv1ZYZtVs3wg5vUp8NielaW5zCOj0yCaQOsvHv9yzL/
	 WimZPJSZbtwBWq7aFQj+VcqXFZb54xzFEBwY+sQ+lfYn3QNg8ZbKi0uct0OgyMFyK5X9g
	 CEOCveeBkQd4v8LmyJGVThRuvYDrF8peCxH0+lCP0VFa3niH8hRV/f8bb5I4LWMmwkyxU
	 mQ84e6W3hStr0LGNYyGa2YZ7XqXydRli8ADCPqj7WTkVYnpse7VcXGKvby5LXqoELcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959839;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TekMeHL/oZMSfvWiB6Bd1nYwuAN2FJhMWBsWwGrzn/0=;
	b=wD823LmxybYZOlikuK9YVA5vBMU4j2XdAH0OCu0VmSav39DFoLX2WoyJp+Uiru6YZWBW
	 IchJDopy133ij9JEtNlxmfd/miv/V/RAyfpvz6BWQlUpa0zAATzlIal5d5RyEJysBL6dk
	 oQcW3qZD6dpx2Y0gxiCV4Pa8Yl4vDKfgoeUPRgpjpIk2wrmgrqFH0qNang8CQeyUqf60u
	 /RZLqQEjXDYKutbOMQ+lq3hyTyww2NQbY7OTDMBZZcFIiNySgDRYfSnG5dgwaHK0EiKar
	 MoaeETPyFAO7Hmr3TAnWt9trev5DqYjSV4gIQQi3ILNH8KN3wBz7YnJsb5zsmWR66hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDFF606A32C;
	Sun, 29 Nov 2026 13:43:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6DB21F000C1;
	Sun, 29 Nov 2026 13:43:53 +0000 (UTC)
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
Subject: Re: [PATCH 0/3] PCI: Fix ECAM config window use-after-free in five
 drivers
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Hongyan Xu <getshell@seu.edu.cn>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
 Marc Zyngier <maz@kernel.org>, 
 Daire McNamara <daire.mcnamara@microchip.com>, 
 Conor Dooley <conor.dooley@microchip.com>, Robert Richter <rric@kernel.org>, 
 Zhou Wang <wangzhou1@hisilicon.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261108105640.875-1-getshell@seu.edu.cn>
References: <20261108105640.875-1-getshell@seu.edu.cn>
Date: Sun, 29 Nov 2026 19:13:45 +0530
Message-Id: <179595982504.2288.5307901597669855886.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=852;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=sObHQMeMo4bqQHzbxdWSSm/qSmgH9v45ZfwMDBfro5Q=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrDCwUzZlsa274IasaB2H+OQTOFlCxAnkJUNKF5
 UB8SHWaNkWJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCawwsFAAKCRBVnxHm/pHO
 9eTsB/wMGmidyKDEGjf0Fc36E2lRF+fijMhE3o4G0wPh9VKLBvAt7kWg9XwBn+aaOBxe+yQkiv0
 iRQ3QqGitbbxo56sBECaMKfehJbx8ucnbaF7OKlU9mSOBtcwvM1YAw8yPaOvQuDW/e5Rhk8NBAM
 87CN8nyHO0X+bACUxwA8NWAMCRCTrrPMUJbwJnBJB6YDqLc+vokEoFED/RmqQKTE4XzOyiG2bei
 /Js+SA3A6sSDpAUQ1H94iU7nA556ey9Ja9nYSBYM6b2rgF9WlLs+7yCl9MsdDuPHu00hwiKs9BQ
 7xT5AdOQD//uu+A1xH/3g6p0tO6Pb/wrcJCjxtuizGzQgTQl
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-08 18:56 +0800, Hongyan Xu wrote:
> Five PCI host controller drivers use pci_host_common_probe() or
> pci_host_common_init() but install no ->remove, so unbinding frees the ECAM
> config window through devres while the bus tree is still registered, and
> the next config space access is a use-after-free.
> 
> Patch 1/3 is the apple driver.  CONFIG_PCIE_APPLE=m plus
> module_platform_driver() means one root command, "rmmod apple_pcie", is
> enough to trigger it.
> 
> This series fixes the lifetime of cfg only.  It does not make these drivers
> safe to unload: apple's IRQ handlers and microchip's PLDA IRQ domains are
> still not released, both pre-existing and out of scope here.
> 

As Marc stated, you should prevent these drivers from unbinding by setting
'suppress_bind_attrs' to properly fix this issue.

- Mani

