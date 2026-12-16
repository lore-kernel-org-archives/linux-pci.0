Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454550;
	b=ngxjNk98+s3uCRx1wDcV39TiPOljzucxo6dyKUod8qmyB1UIJ2dHhJ2gCq4JmjIw9fcv
	 JQHWNW4eigN/VWtTv20fz3TMynOo12ghE5cehFxPG16QXqZtQtMlF6Jm6suex6CmlCx9N
	 /qjLTODfNu4ST0rMUBmb9iIPcvNQ2tRHWJMBCQbb1TSVgJWrScMwdq8enBwOQFYs634xv
	 HJDzR3whESMX9Av2TperLxssEhPmNVqbenVdPfqHQvSPqLgNwAWrTWrukXrVecVYpgOjN
	 wsrHNNasHwcCnwfRcyjQECPmqlOJqkkbtocpCQ76Qm5nzmqrzzSrh6EONPFx0A0IFHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BSQmnuZitRFBWVltjNcZcgOr/OR6fEl8/+4NBzQUCu0=;
	b=kp35Sdi5L7woD+5TwEDHxjwsEd+K+Sttamig19O0G+WIsyWWtJwJdcXSNh5m8CyDYL8r
	 GXVTuRaTvBp28X3AiR6vsBpCp8WaZxjrWUaq/X8AFTF6k+pq/fb3G/Y5kI0Vsi+CHZHJn
	 ml7z18HYRc7HF29GNWtlIKjsDEYF0CHOCyjtkO1W30Yhn7UkPlFBOV0jRXjwjD4ja8N8J
	 arC+A4JlnuJqSOynShggKy0R5mniNQVNZwEFBfdO4BEf+6aMwn3J49ovio1SKVRjm4TUf
	 F4C3Lc+L4HbZ036U2UdDGkUD14T/0Hfv0a2hXX5Xf9K753nm3fkQ8eJL0l+g7RCgowg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="QvSfmO/C";
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6D1606A33C
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 20:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F6D1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=QvSfmO/C
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-865be8e64d5so1375518a34.0
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 12:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797454548; x=1798059348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BSQmnuZitRFBWVltjNcZcgOr/OR6fEl8/+4NBzQUCu0=;
        b=QvSfmO/CXMmDoTOIrnJ4kuxSGRcSFyz0FFZLB0wWPMOFZbss8Sv5CteI8mvXyiHkX+
         UuGqCu+TpVPcZu+yuDNswfmocIntplcAmSfdvtcqZ5aGewCi0t8nDb4pNFxnTbax+kAD
         XwwnwFOEve0CQrcSCq+N/1rIBqU/HjOCHWJ8E6UWQP5aNww6G1wamxb8kp3eEK6k9E52
         5SXbVSfK8+rrjg7SFMeJAjd8gqwd7TCO7fHO81Y1JNnzWEn0izDjyfQ4H0amhzVMxmOz
         OUacJN3Ehao5TBJ7aCDA3aQ17+fj0mhKD3VBxoaw/B9irWC4GznYKjOtHMaCCijw/8U0
         +VqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454548; x=1798059348;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BSQmnuZitRFBWVltjNcZcgOr/OR6fEl8/+4NBzQUCu0=;
        b=rPf9al+s9yGWUoZcwONaYXJh2UcobcZ3Vsv0FxLRmJw6VCuzVUcKJdcVL43fEZN3FF
         TmiDOg5+UOcluWqvLblgZfxJIvk4jOEPSbCUNPs5Cat5tajidKUf7KuDbFWevlNHsYYi
         XvAt3HXyFVHe8xnewYPumb7XTLBxSuMwga4IQHtKUyIakiWmWyTcVElgTUbr9CFnThUa
         mfgyJFEO1BWdUl8d3HZZZRr+E2xyAR5e3DE32ERQiM2tmYV0+tTaVFL4lPgfvGRa8a6y
         oTvNdIH8XnfSIxOo3Junku1cJ3Rv541fq03058Hzd9WJ7e4bGI0KpOC9/5WP7pxZ3p/C
         fvGg==
X-Forwarded-Encrypted: i=1; AL+hErGJEJtkC4zNEx73BL80P2wmuYUwgfr7eSPc38UaT/hGZgsyn8t6JFUzrg1nyk/xs6e9tJYs93/bOk4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQZ5dd9wumVHyclCtM6W6NhY4x36fpCZMJ7529rdgHO5Rw//An
	7ngLk8yy1MN/tz3RVT8xHGJ/L9L2wDjK4hYF2ys3G79IbS7Hb2ppudO4Fhb4DXAXvAg=
X-Gm-Gg: AZFdTZd4xFQFaxcqJKfBlp1v6qcVwo1PyD4MkGQcr0i0zCA9vA6nfj/h1FdCDJoGQul
	jsXfUPoW2A4SMyEccMgl+MmSds/FqpZoy/MaJ0N3YF7M2Ksi82k+0ctxMlApMgAYf5dRPpjQY2G
	uPZoh/K0aft1JPrbUUYqigl0kE5dYvyv3NCkBn8vwwOp8hmW5h7hBKBPYPViJjd/Lq64OQxA7XH
	0/GUTjIZfzLyvy8/W8zHps0FGp8/JAFz/grpMQQLJNYP23hC+ZRdR0vSsRWquCoMTaqd77q2tws
	pmpoqw2Mtr20IejtZSrfSqgMO+RK2i7+JlGHcz2zyJuazkM22l4JcHOy/alhlFw/TezgcunwVs3
	mKFtTkHemqDayBR91kuVgD8JnmRgxOm+cuK5aJSqx3h5fN0eJV9ZExglzDCOI7n4N8GYNzR6m+R
	5VNQ+S1/G95qKFgvZb8nXjuiownyhH256qCAijfpDGeE0234uutTQ0Rap4yXXOZAxvtpNoqPqEP
	UjSoJbJcyTWqIARXnf4OVHBBmvr/XZ0bTyW42OsNONmEdkTIxTAMAYoojugHI/vQv5ETqDnjuuA
	rr4kQQQCv72Rt8mbgsz7FgoDTpVsqy5+4HgMosJc/Wt1OXPqE91HnGQyDA==
X-Received: by 2002:a05:6830:6414:b0:865:c53f:2d28 with SMTP id 46e09a7af769-8661cc9f999mr3089480a34.27.1797454548173;
        Wed, 16 Dec 2026 12:55:48 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm6724332a34.2.2026.12.16.12.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:55:47 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: bhelgaas@google.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	andrea.porta@suse.com,
	alexander.stein@ew.tq-group.com,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/2] PCI: of: update endpoint ranges dynamically
Date: Wed, 16 Dec 2026 14:55:41 -0600
Message-ID: <20261216205544.2437831-1-elder@riscstar.com>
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

This series fixes a bug in PCI devicetree handling code that
affects PCI functions that implement a "pci-ep-bus" sub-node.

If a PCI endpoint function is represented in devicetree, and it
implements a PCI endpoint bus, its ranges property must be created
dynamically.  This is because the PCI function's BAR addresses are
assigned during PCI enumeration, and a static ranges property cannot
assume a particular static BAR address matches what was assigned.

The solution is to dynamically generate a ranges property for PCI
functions defined in devicetree that implement a PCI endpoint bus.
The updated property takes into account the BAR addresses assigned
during PCI enumeration.

Normally only PCI bridges are passed to of_pci_make_dev_node().
To apply to a PCI function, a quirk like this must be is recorded
in "drivers/pci/quirks.c":
  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_TOSHIBA, 0x0220, of_pci_make_dev_node);

This version of the series applies a generated ranges property for
PCI functions passed to of_pci_make_dev_node() *unconditionally*.
Previously, if a ranges property existed and had a non-empty value,
it would be left as-is.  However it would be an error for the ranges
property to not exist, and treating an "empty" ranges property this
way would differ from its normal interpretation.

In addition, this version addresses some issues pointed out by Sashiko.

					-Alex

Version 5 is available here:
  https://lore.kernel.org/all/20261209191511.2042230-1-elder@riscstar.com/

Between version 5 and version 6:
  - If a PCI function is passed to of_pci_make_dev_node(), and it aready
    has a devicetree node containing a "pci-ep-bus" sub-node, we previously
    only updated the ranges property if that property was "empty" (or was
    not found).  Now we replace the ranges property in such a node
    unconditionally.
  - The name assigned in of_pci_update_endpoint_node_ranges() to the
    ranges property is now allocated dynamically.  This is necessary
    because the name is blindly freed when the node eventually gets
    released in __of_prop_free().
  - Previously of_pci_update_endpoint_node_ranges() did not always free
    the property structure on error; it now does.
  - If allocating the "ranges" name fails, we free the property *value*
    in addition to the property structure.
  - of_pci_build_prop_ranges() no longer counts resources, it just allocates
    an array of the maximum number supported.
  - The value allocated in of_pci_prop_ranges() is now freed after passing
    it to of_changeset_add_prop_u32_array() (it was previously leaked).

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
  
Please refer to version 4 for more information about prior versions

Alex Elder (2):
  PCI: of: create a helper for building a ranges property
  PCI: of: update PCI function ranges dynamically

 drivers/pci/of.c          |  99 ++++++++++++++++++++++++++++---
 drivers/pci/of_property.c | 119 +++++++++++++++++++++++++-------------
 drivers/pci/pci.h         |   1 +
 3 files changed, 170 insertions(+), 49 deletions(-)


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0

