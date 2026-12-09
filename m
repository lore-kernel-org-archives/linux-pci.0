Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843716;
	b=nG904c86kAD+ra/QL/9FXMAaleX3HCwSTrpMaaYNa4y0516W/3hAyvAQN/WS4MOQdbCf
	 uBAaBlkMzZv+6d/9uEZkns3EG7iFY+qWh5f00omnh1B9BgjYSeTJGHxvcRqJtb9WxmO8D
	 4v7NZd6JcYp9EtyHauAnDTROWUsSBZ6ooSVH1xKTKe8gDxjresx64ZErroq+/A9WhMsOo
	 o+c/uhDThWeOGlo3HXmojJ9KPJhLkPPc4HPTsHZ7xzXV0rsIoMrkNaki61ZHE+BN4NwYF
	 nw5tNHeoofX4DKrqdKaEqXNarbq6DctRK8BsKBYfjKIMcLFRRNUdCYp9cgyvryQcg7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=66XI9E/RT4O/8aPQaoYK7PQygnSVD6O/dXvRCYlCnQ4=;
	b=L+0B9jHkr9iwBILx7ag4mdbvS7i2YYEjYJ0zbLKpwzvJPlOuqhrrU+HUTX8xLx/u1alL
	 VSG7lXMqXWjP8cyx62L3AM87Iav93kQeHTOH+cP2eAMSFBdQDgXyJq/kJNd9BRDCT+1Af
	 CX+WkZZC4ZOV+5uxE4RtEismP6nm/MaaUhannGVg+rK96n2oadlcJWpbnRlcf4dEizuQO
	 yk0X2Gq+6fDEFYn05R64ClIPtX8AorK5H74BGww9AL4R0v9S+0iUOpyrLyg6O971yKm4F
	 8uhPQ6vnf+E4/3L6/oHBTr0RtaMx/FQwab7vc50MxWWNosKzMPI6d5jlSl8HNNNrimA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=2WKufn0+;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41C2606A325
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 19:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E41C2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=2WKufn0+
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862df509ccbso784839a34.2
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 11:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796843715; x=1797448515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=66XI9E/RT4O/8aPQaoYK7PQygnSVD6O/dXvRCYlCnQ4=;
        b=2WKufn0+QRNDWwFWLkjPgVTLsS8FDc96jgm/cEBM2vOU45F8JwHTa9tr5MaX/q22Pn
         4OXU8wTlFbzq0SAYTajJZngDZFt/xL+vjKPDTM6LV+MBHbSJGJGonhLN3WqrYpq/YGH5
         /Y54/G9dz9hCSX10woAslrYIoSerbbEy9gXkIysCqQwsEc8dftwrFc8+sb6+ud8I8Ge1
         yiWfkamTKPG4zx05aMMthi9lSrxdiSn0N8502gLwcAxze1Eu3w0H87OamA4G8+PsPY3m
         8XHedojhQ3isBiSJOxe5++WvppdyXuoAno+FYvTG+IafqKOrLppxRRbaAlha2XJllGla
         P92g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843715; x=1797448515;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66XI9E/RT4O/8aPQaoYK7PQygnSVD6O/dXvRCYlCnQ4=;
        b=MPI1i6dDz0AIlXpnVJNuiSCSeSuDmlCwraqaLVi4n+8dzxMwgJhPCUXPsvZ3h03a3l
         6yMM+6dxGkw5zEmbfJYIRHIUZchx9frsrdFdO+ZbbE5LR3FbpGf34m52k/daBn1cqjJs
         pDc279NjmxQz+fEn2GAmI7fkDvQUg9zGAbInbZAUpkeXCyD7Z33fhdr2pE5J1AbW8nYG
         Eu0DSH1rFL1FoWKjIR6cycKlmiCPDLXNtMqa3Nzvzc+GDDsWR4FcI6jslm8bF79stG8N
         Hq/79cakO8qASU7nOUh1XGZfO+TQhqfK3uEF8woki8C2qgsURRURMFemQSIn2Vof+cic
         lYmw==
X-Forwarded-Encrypted: i=1; AL+hErFhuhvriQvmW40CVjrtlFNOmcs/2mszD8AYkNlUOpKFPYDL9i01jV09t2nJA7Ok0GfhqNV5Q1NsZ1Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/g65KQHNNixFEBB95Qbp8EWAkl7vIgdvzyeudzWcVQ+O2ZTGth
	GrRrSayCB9fgUH9y394s9IC766eATp7XKhF/rhzLcM6rlmjiMWklyjmY0SaZt7Y0N3M=
X-Gm-Gg: AZFdTZfI42LkJ6gNJCKI0T8+hIMeWRPS8mDsyKpeR26oUBTeDenJ4AGqnWyRn4JpISm
	1cjLKQvSOz4jVe/qPm3+ZmEsiRPEqEYFpSO/jaq5YH5S9NkQvqvaYv9z8/ekUR+O+RcOlEH6Kpr
	cRzD/K5J/PZf2dyILJ/xqWpCBynxOfKgMoyhqjGlkZW1hphC3q9retYZjyS8XZsLxx0Na2JH8vF
	3r5cN2yWIaYL1dl6vE2/Al/UG5rs/oTsO4NOoLizkomCnlfeDJ22Y/9UwS+8mGChTkCf7xPhNfA
	AEUn2xzo+PQ1NcWbTEpIYt2j552CWW5I8GTfS1N63HrEu4hvkgjxXeA8xkMkLtCDeSAD7xaLW6X
	zFBpp6LdhT6QJthwJ4enu/c4KbTEUAWRLuqWt994Tfpeh5lz+lYsMS56vTl1CobxWGt9ji8310C
	/o+S2880Ku551KEGRUXj+5D0MHSwK86LZX8mTaAfBhjc3t7dNW6mZ3Km6T/0+c3BCoLaHOS3q/w
	7kwn1KA+oWbYlUEIskmjScx1dr6snU9IZ2dFOm+SHQ0eLvdLACHWRwYxYSfDe348KWC/y2ptuHy
	jn9gwxzaituV/eBmEinXG0D2Wyk5hm6loOsX
X-Received: by 2002:a05:6830:3e03:b0:861:57d6:b2d8 with SMTP id 46e09a7af769-8643c312fbamr2977278a34.15.1796843714574;
        Wed, 09 Dec 2026 11:15:14 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d997c2dsm2838692a34.24.2026.12.09.11.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:15:14 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: bhelgaas@google.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] PCI: of: update endpoint ranges dynamically
Date: Wed,  9 Dec 2026 13:15:03 -0600
Message-ID: <20261209191511.2042230-1-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series fixes a bug in PCI devicetree handling code.

If a PCI endpoint function is represented in devicetree, and it
implements a PCI endpoint bus, its ranges property must be created
dynamically.  This is because the PCI function's BAR addresses are
assigned during PCI enumeration, and a static ranges property cannot
assume a particular static BAR address matches what was assigned.

The solution is to dynamically generate a ranges property for PCI
functions defined in devicetree that implement a PCI endpoint bus.

					-Alex

Version 4 is available here:
  https://lore.kernel.org/all/20261105212412.591931-1-elder@riscstar.com/

Between version 4 and version 5:
- Updated the subject lines for both patches
- Reworded the second patch description.  It's still a bit long, but
  it's much more direct in explaining its purpose.
- Added Tested-by tag from Alexander Stein.
- Added Reviewed-by tag from Mani.
- Only one space (rather than two) follows a period in the source code
  and patch header.
  
Version 3 is available here:
  https://lore.kernel.org/lkml/20260924222444.1351466-1-elder@riscstar.com/

Between version 3 and version 4:
- Dramatically simplified the description in this cover letter.  See
  earlier versions for a more lengthy explanation.
- Dropped the first patch, which allowed a null pointer for the flags
  argument to of_pci_get_addr_flags().  This wasn't really necessary
  and didn't really add value.
- Indicated clearly that Andrea della Porta has tested this series on
  the Raspberry Pi 5, which uses PCI endpoint bus for its RP1 chip.
  The current statically-defined ranges property works for this system,
  and when the necessary PCI quirk is enabled, the dynamically generated
  ranges property works correctly as well.

Between version 2 and version 3:
- The ranges property for a PCI endpoint with an existing devicetree node
  is only updated if its ranges property has an empty value (i.e., it is
  "ranges;", or is not defined)

Version 2 is available here:
  https://lore.kernel.org/lkml/20260910021919.3421449-1-elder@riscstar.com/

Between version 1 and version 2:
- Included the first patch (which was previously posted in a different
  series)
- Modified the last patch so the ranges property is updated only for
  PCI endpoints having at least one "pci-ep-bus" node
- Rebased on v7.3-rc2 (and the prerequisite series)

Version 1 is available here:
  https://lore.kernel.org/lkml/20260813220717.1394644-1-elder@riscstar.com/

Alex Elder (2):
  PCI: of: create a helper for building a ranges property
  PCI: of: update PCI function ranges dynamically

 drivers/pci/of.c          |  97 ++++++++++++++++++++++++++---
 drivers/pci/of_property.c | 126 +++++++++++++++++++++++++-------------
 drivers/pci/pci.h         |   1 +
 3 files changed, 173 insertions(+), 51 deletions(-)


base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.53.0

