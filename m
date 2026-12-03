Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305222;
	b=5jRXymIn/XXSVeZMyMpXxEO+YG1ip/vbKfv60VpLwW6pvv5FJvl5C94vnPNcv9igr/ly
	 nOEXeDuJnopzNtsM7vhXQ+G5DLkZbbbRMr3Y8q5aEJ+DtDoQ+8eHHIxl6q98S1pfvbY3u
	 5sBLeNJ560ed/s6NgNBo6w8F7Mo75dvWuG3ZS5F73b8dciapCTetSeJ3GNJBbhEQOHDrv
	 5ml+fb5RLewUi4i2OkgfY7oMbMmmgEGNU5d1XD8IAry38epMjRTHq0PxDsOSLDpBW6PPq
	 dFjgf6wbGh1qecoplc1eTK5WmFap8ULAZASa5tOVjnIHPwBX4hOEChuP3VmnkPevCgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305222;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dGh78RKLmi8RbEAHquSgrnPjLYsk+/HAD0xmRtzIorg=;
	b=RwGFjoTuYqpQLkdh3MNd2IoIE0mMQERhhI8W6X9FdgggxDCBtl3j7/ndW3go4z1XgAtz
	 CJ4CNg0tpta5LDeHdzNvLzPEnzfT2WUXLKNXUVFau/qtnyj30Ma2oUgfDCnIc7y5CDRFR
	 bop7bhVNRQs+pDIj8PsPHvf512kDTOxntJ30e3McblebyPZC5s5lDgNF+Nr8/+LFiBA1u
	 8pwy3+/Tl1ZZUSjdoCYSz4azlcq0XZHKGfOfVkjcDT989EkSvhwQ+o0NLc9LCPgzphnPC
	 IKwYBTfhPbSWDBbI+SbYarbpQUfhxmRZ8JebqXb+P9DSLkqg7P3YiS1EHeLv7gbAvSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="vtdEt2f/";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8E0D606A336;
	Thu,  3 Dec 2026 13:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E0D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vtdEt2f/
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 077CC497;
	Thu,  3 Dec 2026 05:40:18 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 393133F7D8;
	Thu,  3 Dec 2026 05:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305220; bh=hc2/2E1ilo15v6Cv3kck0I5ts1yCgSyLjCz+kY0hhb8=;
	h=From:Subject:Date:To:Cc:From;
	b=vtdEt2f/d5mdCE3Qx9vpXB3IgusrfV0fyim3iYIAStTaRy5GSW5yLScC7ztxVBEzX
	 WSBXoVFvPU8mQQ57b1NgK6pKnJ4qnxogSrJDyt0CI1wpd2zkxwvvldF+vkEjiUuE6x
	 FAq3NNouNSUkOM3LhfwdYo6sTKlkbmYbH5G14CkQ=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Subject: [PATCH v8 00/22] ACPI: APEI: share GHES CPER helpers and add DT
 FFH provider
Date: Thu, 03 Dec 2026 13:40:05 +0000
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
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
X-B4-Tracking: v=1; b=H4sIADVxEWsC/5XR22qEMBCA4VdZct1IZszJvep7lCI51kBXl0Rsy
 +K7Ny4U66WXE8j3h8yDlJBTKOR6eZAcllTSNNZBv1yIG8z4EWjydSbIUDJERufpnlyhZrjNyTK
 g2ZQ+xqE3+dancQ55NJ/9JoUvaqP3TkWnnLGkivccYvp+1t7e6zykMk/55xlfYDvdOgIQFABqL
 hrQwAE6Clsw+KY2zWtNNW66kY1Y8O/a+ectSBltuYoGvWoF2KPMd1mAPifzKnOUnZZKWCPhKIt
 /MnbnZFFlDEww5muA41GWuyxBnZNllTuIqi5AcWPYUVa7rNjJ31BV1rY1WiBIF+Iur+v6C9Dq6
 OmDAgAA
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, 
 Hanjun Guo <guohanjun@huawei.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, 
 Saket Dumbre <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>, 
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
 Mahesh J Salgaonkar <mahesh@linux.ibm.com>, 
 Oliver O'Halloran <oohall@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 Ahmed Tiba <ahmed.tiba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
 acpica-devel@lists.linux.dev, linux-cxl@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-edac@vger.kernel.org, 
 linux-doc@vger.kernel.org, pawel.chmielewski@intel.com, 
 rdunlap@infradead.org, justin.he@arm.com, David.Hu2@arm.com, 
 Michael.Zhao2@arm.com, icheng@nvidia.com, Dmitry.Lamerov@arm.com, 
 maciej.wieczor-retman@intel.com, sourabhjain@linux.ibm.com, 
 sashiko-bot@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=4377;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=hc2/2E1ilo15v6Cv3kck0I5ts1yCgSyLjCz+kY0hhb8=;
 b=kltb+vqxbvR/VnILY0j6rbxEdlzCvwMDpCuC8l7LY5nItAhVlv0mDhUqeE5edfmh8XosW30Vc
 oiavTp+WeatBEBl4INnlPrcohbjs/yY/roEscvxJEJXQgxcHPug4sNf
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

This is v8 of the GHES refactor series, rebased onto v7.4-rc5.

The rebase incorporates the relevant fixes already present in v7.4-rc5.
Separate preparatory patches address the remaining findings reported by
Sashiko. These functional fixes are kept separate from the mechanical
GHES CPER helper movements to simplify review.

Changes in v8:
- Rebase the series onto v7.4-rc5.
- Retain the relevant fixes that landed upstream after v7.
- Add separate preparatory patches for the remaining Sashiko findings.
- Wait for RCU readers before unmapping GHES error status registers.
- Avoid traversing the GHES device list from the EDAC driver.
- Track the error status pool allocation size used for queued records.
- Drain deferred IRQ work before releasing a GHES source.
- Apply GHESv2 read-acknowledge masks without an additional shift.
- Revalidate the error status length after copying the complete record.
- Free an error status cache entry when no cache slot can be selected.
- Include architecture ACPI declarations directly from efi/cper.
- Permit multiple users to extend the shared error status pool.
- Keep task-work allocations valid until error reporting completes.
- Reset FRU metadata for every CPER section.
- Validate the remaining length before reading a CPER section.
- Keep the original GHES CPER helper movement patches mechanical.

Link to v7: https://lore.kernel.org/r/20260708-topics-ahmtib01-ras_ffh_arm_internal_review-v7-0-8b3a85216cef@arm.com

---
Ahmed Tiba (22):
      ACPI: APEI: GHES: wait for RCU readers before unmapping
      EDAC: ghes: avoid traversing the GHES device list
      ACPI: APEI: GHES: track error status pool allocation size
      ACPI: APEI: GHES: drain deferred work before freeing a source
      ACPI: APEI: GHES: apply read-acknowledge masks directly
      ACPI: APEI: GHES: revalidate the error status length after copying
      ACPI: APEI: GHES: free an estatus cache entry when no slot is found
      efi/cper: include architecture ACPI declarations directly
      ACPI: APEI: GHES: allow the error status pool to be extended
      ACPI: APEI: GHES: keep task work valid through error reporting
      ACPI: APEI: GHES: reset FRU metadata for each CPER section
      efi/cper: validate the remaining length before reading a section
      ACPI: APEI: GHES: share macros via a private header
      ACPI: APEI: GHES: move CPER read helpers
      ACPI: APEI: GHES: move GHESv2 ack and alloc helpers
      ACPI: APEI: GHES: move estatus cache helpers
      ACPI: APEI: GHES: move vendor record helpers
      ACPI: APEI: GHES: move CXL CPER helpers
      ACPI: APEI: introduce GHES CPER helper configuration
      ACPI: APEI: share GHES CPER helpers
      dt-bindings: firmware: add arm,ras-cper
      RAS: add firmware-first CPER provider

 Documentation/admin-guide/RAS/main.rst             |   15 +
 .../devicetree/bindings/firmware/arm,ras-cper.yaml |   52 +
 MAINTAINERS                                        |    6 +
 drivers/Makefile                                   |    2 +
 drivers/acpi/Kconfig                               |    9 +
 drivers/acpi/acpi_extlog.c                         |    7 +-
 drivers/acpi/apei/Kconfig                          |    2 +
 drivers/acpi/apei/Makefile                         |    1 -
 drivers/acpi/apei/ghes.c                           | 1129 +------------------
 drivers/acpi/apei/ghes_cper.c                      | 1159 ++++++++++++++++++++
 drivers/edac/ghes_edac.c                           |   38 +-
 drivers/firmware/efi/cper-x86.c                    |    1 +
 drivers/firmware/efi/cper.c                        |    3 +
 drivers/pci/pcie/aer.c                             |    4 +-
 drivers/ras/Kconfig                                |   13 +
 drivers/ras/Makefile                               |    1 +
 drivers/ras/cper-esource.c                         |  356 ++++++
 include/acpi/ghes.h                                |   11 +-
 include/acpi/ghes_cper.h                           |  154 +++
 include/cxl/event.h                                |    4 +-
 20 files changed, 1825 insertions(+), 1142 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20260220-topics-ahmtib01-ras_ffh_arm_internal_review-bfddc7fc7cab

Best regards,
-- 
Ahmed Tiba <ahmed.tiba@arm.com>

