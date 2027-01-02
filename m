Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913982;
	b=4+RHFrJDSRhPdFjDnUmAMjABWfcyxqBP+/D7EphcAueoB68DMqJm4YbW8fU2uT6c4OUc
	 RKKUw1lSvkrjvCDQsPr7xFtRqLyI2YtspKZD3KGrSRMys1M0LsWIKGatVO66e8SakwJaO
	 41XFDamdlbvAMMUqC6Am2oWsfjOo+Mw6W6tVm75s53kKThF67uFFVGmhP1fdL1GI+UpTA
	 +6/fOPN/FEP5yE5Qcj0S/2tx0KLUsrcil3hF1kLX+LABi56ZL4dOFt5xahgKnjmMLLQaA
	 UqOYlfPr9zix8T9GFi7AfJZ3NwjG7dUjCRvdIvtIVIYbQcSwDzRInPQ0BxedBLgc0ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913982;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lVDj9wsNF3b/3AciH1HfxMvknthmUd86Ee4kkCmeqn0=;
	b=a82EbKsg0i9OptXa4qbyPnTr7btZe4rmbTCZvziH4+2wN/BYX9IaOG5B0bcT4UT+nV8s
	 fQkSx7Ao4b5FDVFeO6dOx737f71jb/Ll2ypI08o+zz1TlwXrV21yn2GN/MKnYqqwNJThE
	 GNpBtCeAGokLyBUyrVdkhKdxVOkEIJWXkzDKbQlbehZLHO9ShtgV9oTw/xytMhVDwCE7P
	 kZKfZiyGcNTP6UGWuY6Oyl2EsOUeBiVPuR3/4toj2Pt3aV8cpSJXLQHY0vZvEsKxXvbNf
	 qbb15j3JN4kmnsBDNCFsZHR9P5IGl5qLeadWDOdJXs7D2N/rB07P3BVgngQ7Na7ScgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huQ+EYdG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D78606A31F;
	Sat,  2 Jan 2027 18:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huQ+EYdG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3247F1F000C4;
	Sat,  2 Jan 2027 18:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913982;
	bh=lVDj9wsNF3b/3AciH1HfxMvknthmUd86Ee4kkCmeqn0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=huQ+EYdGvHoiBjq8g+L9Zfk1l1QIbY0MAv9qa9Y7JkXdkAalonx704SDnEBAHXmXH
	 KWTMysddpN4HNTlSVMnBvpQznAZLBl/nF5dHjZh4NVnzET1vIA1/CWfVdvG2Rwuc4g
	 SWwFCwogadow2o1COMwPTRpIP7N/gPk5NSSlWxPz9QkQPsOrwLBkrI2mV2rn0C4Kj0
	 G+APx7OhfhcLuMMuESX0i+nUZjowqBejLF06gEqsfqmMnSgwP3+WWIdwme/T464saJ
	 raNMmmQP6mY/Q5vQuQPn7t+GCvAsLD5RKQZXcVkd1/1DNwcCSVXIa83wYgWuj3bO8+
	 aQXug0Fiwec8g==
Date: Sat, 2 Jan 2027 10:19:41 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
Cc: "Andrew Lunn" <andrew@lunn.ch>, "Alice Mikityanska"
 <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>, "Tariq Toukan"
 <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <bhelgaas@google.com>, <robin.murphy@arm.com>, "Saeed Mahameed"
 <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch" <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
Message-ID: <20270102101941.535cea57@kernel.org>
In-Reply-To: <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
	<20261207205900.4033348-12-alexei.starovoitov@gmail.com>
	<79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com>
	<DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com>
	<36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch>
	<DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 02:13:41 +0000 Alexei Starovoitov wrote:
> On Fri, Dec 11, 2026 at 04:08 PM Andrew Lunn <andrew@lunn.ch> wrote:
> >> things working. I recall few debates from the past where some
> >> people argued strongly that it's impossible or very hard to do  
> >
> > If it is hard to do, why do most new drivers actually do it correctly?  
> 
> It's not hard to write. It's hard to test when code runs only when
> an allocation fails.
> I don't recall drivers adopting fail_malloc hooks.

page pool has a alloc fail hook, there's a HW drv selftest which
exercises it so failed restart should more or less work for all 
major vendors.
