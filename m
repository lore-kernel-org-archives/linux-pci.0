Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892091;
	b=AdBPOVdPYDuCJsAa6KVo+FeVmdCq8cYrn+3KEJ02/jIn9qQtNMVsV4yLsTZXogS2fHi7
	 wX4mtaPMNqrLuzxofHXszz9P5hySErzV8o5MQIl5XrR27QtNr3tQeM1lPXAMUMIsxGFyI
	 0SdAeuEq1g3XCfX/xv/lydfubT2+H7wSjCJzlaFilmaX8YQY3OR+Bx6O0muypC9pEa80w
	 oGnhtsy2JIG6Q9hAhewBIy1rgYgVkoxaqEGLoOUjpQ2KiMqF6wx+hy/MGtvzmXHmx/SBe
	 fAFri9m2Rzo9lTDahfriMUY9ZtjnKAad1fAU+HB+F1jgQ1vcFkcwbuRj+LYe/aAwPrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892091;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YE7yNd+2sEuzWBn4Qw+NS00HWtVaZlBLQTQvwyrRc4c=;
	b=xuGAPNk/tAOYLhhTN8pdBEvioqotYzVFqxTnERtYIk+efsH0SUQ+YA58SU40220UWUfa
	 E9eu1Y+ep4WsXI8GiQdJ43qTMekOCvnezO8XDNX7SZfFyfhyTVVdOBNVt9rBxGD3kwkNR
	 kLpNgYWB/sw475GxsvbL6fiU1F/Czd73wV8NKNgV4qBaIjIMwybjborZVniZdijXlEqzL
	 N8CC06+cRrEX61XPdsTNQmAtucZ104gZek14HycEh6de/SFDkNKBMppvGe1dREJ8ktkQN
	 2IGUXb72GRbsMKYNGUyZVK5y5QVcVrzTmOpHKa4/S7eFJpTaDRYTSRiDETYH0kvuaCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D09606A31A;
	Thu, 10 Dec 2026 08:41:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DAD01F00A11;
	Thu, 10 Dec 2026 08:41:28 +0000 (UTC)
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
Subject: Re: [PATCH] PCI: dwc: Skip the empty CFG1 window for a two-bus
 ECAM range
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Cc: mani@kernel.org, jingoohan1@gmail.com, lpieralisi@kernel.org, 
 kwilczynski@kernel.org, bhelgaas@google.com, robh@kernel.org, 
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <CADy1qsYumu=QY34qDxL2dPjQc4teadMaMgFS4rR2iAr3rMiqag@mail.gmail.com>
References: <CADy1qsYumu=QY34qDxL2dPjQc4teadMaMgFS4rR2iAr3rMiqag@mail.gmail.com>
Date: Thu, 10 Dec 2026 14:11:24 +0530
Message-Id: <179689208438.82809.4293595299959570042.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1890;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=rUCspOTacvQ7MFKWOaC5+0D1kJuFDaO8GAx7H0eiHnY=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGmW3YivRbtqLVXDynHQZ4RKMDVc/LnliYel7x
 poqmJThDTWJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxpltwAKCRBVnxHm/pHO
 9UsTB/4+kphK1thiEwnObYxAVYop+a9f40kv64Kr54cDc8t20NJmg3bJiyvw52VoFRINo8hJ1iE
 m8f4HgcdEt5LrZuImoRyb1Dn/LAgaUsDZkKo10HG7n1sLEepaAMLOVlsOoCwXr6h+RhR3IcFROh
 PquNMuDepINMpBcx+rMGKPZgvlqbLC+pROE2nV0gMR3HsaO8ZJ1+xwYZJGgWJ5KWkPadpX/QR7W
 VHxqJ55bE2ywYxsfvC3w5CP747uNg1a/crhbx373AfGQWAVyU8VxgRFwaJHhKbOZCEzDkP03W3w
 PXWQ17Snuzr8HBzVOyE6KbXocxsXj9duf6f7NAy10eqYuILj
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-26 14:28 -0500, Felipe Infante de Castro wrote:
> From 3998bb6c6f965ccc9b5ead4fd7c2e7862fa513d5 Mon Sep 17 00:00:00 2001
> From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
> Date: Thu, 26 Nov 2026 13:54:01 -0500
> Subject: [PATCH] PCI: dwc: Skip the empty CFG1 window for a two-bus ECAM range
> 
> With the iATU-based ECAM mechanism and a host bus resource of [bus 00-01]
> (bus-range = <0 1> in a device tree), dw_pcie_config_ecam_iatu() programs
> the CFG0 window for bus 1 and then requests a CFG1 window of zero bytes:
> 
>   atu.size = (SZ_1M * bus_range_max) - SZ_2M;
> 
> dw_pcie_prog_outbound_atu() rejects a zero-size window with -EINVAL, the
> error propagates through dw_pcie_host_init() and the host bridge is never
> registered.
> 
> resource_size() counts both ends of the range, so [bus 00-01] holds two
> buses. Bus 0 uses the DBI registers and bus 1 uses the CFG0 window. A
> CFG1 window is needed only from bus 2 on, that is for three buses or
> more. The early return tests "bus_range_max < 2", which lets the two-bus
> case through.
> 
> Return early for two buses as well.
> 
> Tested by replaying dw_pcie_config_ecam_iatu() and
> dw_pcie_prog_outbound_atu() in user space against memory-backed
> registers, for every bus count from 2 to 256 at two ECAM bases. Without
> the change the two-bus case fails with -EINVAL; with it all 510 cases
> pass and the CFG1 window for three or more buses is unchanged. Not
> tested on hardware with a two-bus range.
> 

Code change looks good to me. But you really need to send the patch inline, not
as an attachment.

> Fixes: f6fd357f7afb ("PCI: dwc: Prepare the driver for enabling ECAM mechanism using iATU 'CFG Shift Feature'")
> Assisted-by: OpenAI Codex
> Assisted-by: Claude Fable 5.2

These Assisted-by tags are no longer relevant, drop them.

- Mani


