Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.13.118.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443239;
	b=NZcs0hkeEtwwBMa8Sqb4NbWDvzCVqXq9Wt4IhehB7SLEJavyvSBjrISGYLuTyhfOgtHc
	 46oMmzmS82gYctK1y5OVGG3SSUKb3ZkJnnUCUJZLLMMHJ+63d6RzYtCY9Xlv1FMzTIdAu
	 o1yvay1rjs0z9uSrxFFdlqphzYQRqZ6/QG8KmooYO9jepiCLSFsnkxuvZtx7MlFtKwIjG
	 xgtwto3tYWrlL9LYBpHFJYBFczg5FxWuZDOStREmM2r8op7wrfx8kyo8BIdlkuuv++eEK
	 I788RJ4bD+mwYmm4b0pLRN92mNZOKcXL7PZsbCZ4RzuqmUZ5hRsRqRfWicbznl4syYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443239;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=CW+abFf3cHKXuhRp/E0Tf9nH33EHXsnnUgp0hjqsmxI=;
	b=VPIQfWqZ2hpOBmPJMU22/W9TrGa3lnqUbJ4TKcpW4udGqO8VRqwNQbIr9FG5NXrVAzrU
	 QOlhszQTfuex7yeqaHlhnF9CNqB/KgWJNiR4q7vgS8PKVxXw5lPqzkx/WFsIr2B63sTMS
	 phMLVwsnjs16fIRKu10CxbYGExZy5+ued/yi23yhX8SRjnvdNMr+bZV8YyDw/VOMDkVx1
	 1hLfLS8h5HFoJYspoBGBGLSgcAQcRVG+veD5O0UgEKI3fVII47Nkbklp9u4KVl45iWUyL
	 w07OwmNaqCnFd0Oa2hgx82yRN7KJVfoFYGVrIGjpJVeJvjxkpuUJGfguyag5uiK+8CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asrmicro.com;
	spf=pass smtp.mailfrom=asrmicro.com;
	arc=none smtp.remote-ip=210.13.118.86
Received: from spam.asrmicro.com (asrmicro.com [210.13.118.86])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4483606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 07:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4483606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asrmicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asrmicro.com
Received: from sh-exch01.asrmicro.com (sh-exch01.asrmicro.com [10.1.24.97])
	by spam.asrmicro.com with ESMTPS id 6BS7Xflp025089
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 15:33:41 +0800 (GMT-8)
	(envelope-from xianhutan@asrmicro.com)
Received: from asrmicro.com (10.26.130.183) by sh-exch01.asrmicro.com
 (10.1.24.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 28 Dec
 2026 15:33:44 +0800
From: Xianhu Tan <xianhutan@asrmicro.com>
To: Manivannan Sadhasivam <mani@kernel.org>
CC: Linus Torvalds <torvalds@linux-foundation.org>,
        Bjorn Helgaas
	<helgaas@kernel.org>, <linux-pci@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Rob Herring <robh@kernel.org>,
        Lorenzo
 Pieralisi <lorenzo.pieralisi@arm.com>,
        <kwilczynski@kernel.org>, Mike
 Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        David
 Matlack <dmatlack@google.com>, <ilpo.jarvinen@linux.intel.com>,
        Arnd Bergmann
	<arnd@arndb.de>, Niklas Cassel <cassel@kernel.org>,
        Sebastian Reichel
	<sebastian.reichel@collabora.com>
Subject: Re: [GIT PULL] PCI changes for v7.5
Date: Mon, 28 Dec 2026 15:33:42 +0800
Message-ID: <20261228073342.4137418-1-xianhutan@asrmicro.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ay1laqjLLcimnjYA@debian>
References: <ay1laqjLLcimnjYA@debian>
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
Content-Type: text/plain
X-ClientProxiedBy: sh-exch02.asrmicro.com (10.1.24.98) To
 sh-exch01.asrmicro.com (10.1.24.97)
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:spam.asrmicro.com 6BS7Xflp025089

Hi Mani,

Thanks a lot for digging into this and for the quick fix, and sorry for the
trouble 85658db5ce93 caused.

On our ASR platform there is no PCIe Switch in the hierarchy: the endpoint
sits directly under the Root Port, so there is no intermediate bridge that
can be runtime-suspended. We can't reproduce the "device behind a suspended
bridge" case here, so I can't help with the validation either.

So if you are willing to take over this fix and drive it into a proper patch,
I would be very grateful. I'm happy to help with review, share the background
and test results of the original commit, and test follow-up patches for
regressions on our side.

Thanks again.

-- 
Xianhu Tan <xianhutan@asrmicro.com>
